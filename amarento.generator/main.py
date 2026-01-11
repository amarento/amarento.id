from generator import generate_general_info, generate_guest_list


def main():
    # Generate general information
    generate_general_info(
        filename="Amarento_GuestList_Template.xlsx",
        output="Amarento_GuestList_Test.xlsx",
    )

    # Generate guest list
    generate_guest_list(
        filename="Amarento_GuestList_Test.xlsx",
        num_guests=150,
        output="Amarento_GuestList_Test.xlsx",
    )


if __name__ == "__main__":
    main()
