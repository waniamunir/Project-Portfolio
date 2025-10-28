import requests
import json
from datetime import datetime

def display_availability(classes):
    print("{:<15} {:<15} {:<15} {:<20}".format(
        'CLASS ID', 'CLASS NAME', 'AVAILABLE SPOTS', '   SCHEDULED FOR'))
    print("-" * 80)

    for c in classes:
        print("{:<15} {:<15} {:<15} {:<20}".format(c["class_id"], c["class_name"], c["available_spots"] , c["scheduled_for"])
        )

def get_class_availability():
    result = requests.get(
        'http://127.0.0.1:5000/availability'
    )
    return result.json()

def book_class(member_id, class_id, booking_date):
    data = {
        "member_id": member_id,
        "class_id": class_id,
        "booking_date": booking_date
    }
    response = requests.post('http://127.0.0.1:5000/add-booking',json=data)
    return response.json()

def cancelling_a_booking(booking_id):
    response = requests.delete('http://127.0.0.1:5000/cancel-booking/' + (str(booking_id)))
    if response.status_code == 200:
        print("Booking {} cancelled.".format(booking_id))
    else:
        print("Failed to cancel booking.")


def run():
    print('#################################')
    print('Welcome to our gym booking system')
    print('#################################')
    print()

    booking_question = input("Would you like to book a class (y/n) ? ").lower()
    if booking_question == 'y':
        print ('###### AVAILABLE CLASSES ######')
        print()
        availability = get_class_availability()
        display_availability(availability)

        member_id = int(input("Please enter your member id : "))
        class_id = int(input("Please enter your chosen classes class id : "))
        booking_date = datetime.now().strftime("%Y-%m-%d %H:%M:%S")

        book_class(member_id, class_id, booking_date)
        print()
        print('Booked successfully.')

    make_a_cancellation = input("Would you like to make a cancellation ? (y/n) : ").lower()
    if make_a_cancellation == 'y':
            booking_id = int(input("Please enter your booking id : "))
            cancelling_a_booking(booking_id)

    print()
    print('See you soon!')

if __name__ == '__main__':
        run()




