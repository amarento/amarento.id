import usb.core
import usb.util
from usb.backend import libusb1

def main():
  try:
    backend = libusb1.get_backend()
    dev = usb.core.find(idVendor=0x2D37, idProduct=0x9229, backend=backend)

    if dev is None:
        raise ValueError("Printer not found")

    dev.set_configuration()
    cfg = dev.get_active_configuration()
    intf = cfg[(0, 0)]
    usb.util.claim_interface(dev, intf.bInterfaceNumber)

    # Find bulk OUT endpoint
    endpoint = usb.util.find_descriptor(
        intf,
        custom_match=lambda e: usb.util.endpoint_direction(e.bEndpointAddress) == usb.util.ENDPOINT_OUT
    )

    guest_name = "GUEST NAME"
    guest_table = "TABLE 1"
    guest_link = "https://www.amarento.id"
    
    label = f"""
    SIZE 40 mm,30 mm
    GAP 3 mm,0
    CLS
    TEXT 75,50,"3",0,1,1,"{guest_name}"
    TEXT 100,80,"3",0,1,1,"{guest_table}"
    QRCODE 100,120,L,4,A,0,"{guest_link}"
    PRINT 1
    """

    dev.write(endpoint.bEndpointAddress, label)
    usb.util.release_interface(dev, intf.bInterfaceNumber)
    
    
  except Exception as e:
    print(f"Error: {e}")
    
if __name__ == "__main__":
  main()
