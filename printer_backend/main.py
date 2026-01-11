from fastapi import FastAPI, Form, Request 
from fastapi.responses import HTMLResponse, JSONResponse
from fastapi.middleware.cors import CORSMiddleware

import usb.core
import usb.util
from usb.backend import libusb1

app = FastAPI()

# CORS middleware to allow requests from any origin
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

#--------------------------------------------------------------------------------
#LABEL BUILDER
#--------------------------------------------------------------------------------

def build_label(guest_name: str, guest_table: str) -> bytes:
    MAX_LINE_LENGTH = 20  # Max characters per line before wrapping
    CHAR_WIDTH = 12       # Estimated character width in dots (font size "3")
    LABEL_WIDTH = 265    # 40mm * 8 dots/mm

    def split_name(name):
        words = name.split()
        lines = []
        current_line = ""
        for word in words:
            if len(current_line + " " + word) <= MAX_LINE_LENGTH:
                current_line = (current_line + " " + word).strip()
            else:
                lines.append(current_line)
                current_line = word
        if current_line:
            lines.append(current_line)
        return lines

    def center_x(text):
        text_pixel_width = len(text) * CHAR_WIDTH
        return max(0, int((LABEL_WIDTH - text_pixel_width) / 2))

    guest_link = f"https://www.amarento.id/guest/{guest_name.replace(' ', '%20')}"
    name_lines = split_name(guest_name)

    y = 30
    spacing = 30
    lines_cmd = ""

    # Print guest name (multi-line)
    for line in name_lines:
        x = center_x(line)
        lines_cmd += f'TEXT {x},{y},"3",0,1,1,"{line}"\n'
        y += spacing

    # Add TABLE: prefix and center the entire text
    table_text = f"TABLE: {guest_table}"
    x_table = center_x(table_text)
    lines_cmd += f'TEXT {x_table},{y},"3",0,1,1,"{table_text}"\n'
    y += 40

    # QR Code below everything, adjusted for center
    qr_x = center_x("") - 20  # Adjust as needed for printer model
    lines_cmd += f'QRCODE {qr_x},{y},L,3,A,0,"{guest_link}"\n'

    return f"""\
SIZE 40 mm,30 mm
GAP 3 mm,0
CLS
{lines_cmd}PRINT 1
""".encode()



#--------------------------------------------------------------------------------    
# USB Printer Function
#--------------------------------------------------------------------------------

def send_to_printer(label_data: bytes):
    backend = libusb1.get_backend()
    dev = usb.core.find(idVendor=0x2D37, idProduct=0x9229, backend=backend)
    
    if dev is None:
        return False, "Printer not found"
    
    dev.set_configuration()
    cfg = dev.get_active_configuration()
    intf = cfg[(0, 0)]
    usb.util.claim_interface(dev, intf.bInterfaceNumber)

    ep_out = usb.util.find_descriptor(
        intf,
        custom_match=lambda e: usb.util.endpoint_direction(e.bEndpointAddress) == usb.util.ENDPOINT_OUT
    )

    if ep_out is None:
        return False, "No OUT endpoint found"

    dev.write(ep_out.bEndpointAddress, label_data)
    usb.util.release_interface(dev, intf.bInterfaceNumber)

    return True, "Label sent to printer"


#---------------------------------------------------------------------------------
# FastAPI Routes
#---------------------------------------------------------------------------------

@app.get("/", response_class=HTMLResponse)
async def index():
    return """
    <html>
    <head><title>Test Guest Label</title></head>
    <body>
        <h1>Print Guest Label</h1>
        <form action="/web-print" method="post">
            Guest Name: <input type="text" name="guest_name" /><br/>
            Guest Table: <input type="text" name="guest_table" /><br/>
            <input type="submit" value="Print Label" />
        </form>
    </body>
    </html>
    """
    
@app.get("/printer-status")
async def printer_status():
    try:
        backend = libusb1.get_backend()
        dev = usb.core.find(idVendor=0x2D37, idProduct=0x9229, backend=backend)
        
        if dev is None:
            return JSONResponse(content={"status": "error", "message": "Printer not found"})
        
        dev.set_configuration()
        cfg = dev.get_active_configuration()
        intf = cfg[(0, 0)]
        usb.util.claim_interface(dev, intf.bInterfaceNumber)

        return JSONResponse(content={"status": "success", "message": "Printer is connected"})
    except Exception as e:
        return JSONResponse(content={"status": "error", "message": str(e)})
    
@app.post("/print")
async def print_label(request: Request):
    data = await request.json()
    guest_name = data.get("guest_name", "UNKNOWN")
    guest_table = data.get("guest_table", "UNKNOWN")
    
    label = build_label(guest_name, guest_table)
    ok, msg = send_to_printer(label)
    
    return JSONResponse(status_code=200 if ok else 500, content={"Status": msg})

@app.post("/web-print")
async def web_print(guest_name: str = Form(...), guest_table: str = Form(...)):
    label = build_label(guest_name, guest_table)
    ok, msg = send_to_printer(label)
    
    return HTMLResponse(content=f"<p>{msg}</p><a href='/'>Go Back</a>", status_code=200 if ok else 500)


"""EXECUTE
uvicorn main:app --reload
# To run the FastAPI server, use the command above in your terminal.
# You can then access the web interface at http://localhost:8000/
# Make sure you have the required packages installed:"""