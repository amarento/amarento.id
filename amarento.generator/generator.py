import pandas as pd
import random
from faker import Faker

fake = Faker("id_ID")


def generate_general_info(filename, output="Amarento_GuestList_Test.xlsx"):
    df = pd.read_excel(
        filename,
        header=None,
        sheet_name="FormBlank",
    )

    # Data fields to fill (10 rows)
    fields = [
        "Nama Bride and Groom",
        "Nama Orang Tua Groom",
        "Nama Orang Tua Bride",
        "Tanggal Acara",
        "Jumlah Pax",
        "Lokasi Holmat",
        "Jam Holmat",
        "Lokasi Resepsi",
        "Jam Resepsi",
        "EO",
    ]

    def generate_field_value(field):
        if field == "Nama Bride and Groom":
            return f"{fake.first_name_male()} {fake.last_name_male()} & {fake.first_name_female()} {fake.last_name_female()}"
        elif field == "Nama Orang Tua Groom":
            return f"Bpk. {fake.last_name()} & Ibu {fake.last_name()}"
        elif field == "Nama Orang Tua Bride":
            return f"Bpk. {fake.last_name()} & Ibu {fake.last_name()}"
        elif field == "Tanggal Acara":
            return fake.date_between(start_date="+1d", end_date="+180d").strftime(
                "%d.%m.%Y"
            )
        elif field == "Jumlah Pax":
            return random.randint(50, 500)
        elif field == "Lokasi Holmat":
            return fake.company() + " Hall"
        elif field == "Jam Holmat":
            return f"{random.randint(8, 11):02d}:{random.choice(['00', '30'])}"
        elif field == "Lokasi Resepsi":
            return fake.company() + " Ballroom"
        elif field == "Jam Resepsi":
            return f"{random.randint(12, 20):02d}:{random.choice(['00', '30'])}"
        elif field == "EO":
            return fake.company()
        else:
            return ""

    # Fill column 'C' (which is the 3rd column) rows 4 to 13 in the DataFrame
    # Note: pandas DataFrame index is zero-based, so row 4 in Excel is index 3 in pandas
    for i, field in enumerate(fields):
        # column index 2 = column C
        df.iat[i + 3, 2] = generate_field_value(field)

    # save back to Excel (this will overwrite the file)
    df.to_excel(output, index=False, header=None, sheet_name="FormBlank")
    print("Data filled and saved with pandas.")


def generate_guest_list(
    filename, num_guests=150, output="Amarento_GuestList_Test.xlsx"
):
    # Configuration
    start_row = 15  # Excel row to start writing
    start_col = 1  # Column B (Excel is 1-based)
    # Column mapping: B=2, C=3, D=4, E=5, F=6, G=7, H=8

    # Data pools
    sides = ["BRIDE", "GROOM"]
    table_names = (
        [f"A{i}" for i in range(1, 11)]
        + [f"B{i}" for i in range(1, 11)]
        + ["VIP", "Family"]
    )

    def random_wa():
        number = "62" + "".join(str(random.randint(0, 9)) for _ in range(10))
        return "'" + number

    def random_bool():
        return random.choice([True, False])

    def random_total_pax():
        return random.randint(1, 5)

    # Generate guest list data
    guest_list = []
    for _ in range(num_guests):
        guest = [
            fake.name(),  # Nama Penerima RSVP
            random_wa(),  # Nomor WA
            random.choice(sides),  # Side
            random.choice(table_names),  # Table Name
            random_total_pax(),  # Total Pax RSVP
            random_bool(),  # Holy Matrimony
            random_bool(),  # Reception
        ]
        guest_list.append(guest)

    df = pd.read_excel(
        filename,
        header=None,
        sheet_name="FormBlank",
    )
    needed_rows = start_row + num_guests
    needed_cols = start_col + 7
    if df.shape[0] < needed_rows:
        # Add empty rows if needed
        for _ in range(needed_rows - df.shape[0]):
            df = pd.concat(
                [df, pd.DataFrame([[None] * df.shape[1]])], ignore_index=True
            )

    if df.shape[1] < needed_cols:
        # Add empty columns if needed
        for _ in range(needed_cols - df.shape[1]):
            df[df.shape[1]] = None

    # Fill the DataFrame with guest data
    for i, guest in enumerate(guest_list):
        df.iloc[start_row + i, start_col : start_col + 7] = guest

    headers = [
        "Nama Penerima RSVP",
        "Nomor WA (format: 621234567899)",
        "Side (BRIDE/GROOM)",
        "Table Name",
        "Total Pax RSVP",
        "Holy Matrimony",
        "Reception",
    ]
    df.iloc[start_row - 1, start_col : start_col + 7] = headers
    df.to_excel(output, index=False, header=None, sheet_name="FormBlank")
    print(
        f"Guest list written to {filename} from row 15 to {15 + num_guests - 1}, columns B to H."
    )
