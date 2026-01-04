from flask import Flask, jsonify, request
from db_utils import get_available_classes, book_a_class, cancel_a_booking

app = Flask(__name__)

@app.route('/availability', methods=['GET'])
def get_availability():
    classes = get_available_classes()


    available_classes = []
    for row in classes:
        available_classes.append({
            "class_id": row[0],
            "class_name": row[1],
            "available_spots": row[2],
            "scheduled_for": row[3]
        })

    return jsonify(available_classes)

@app.route('/add-booking', methods=['POST'])
def add_booking():
    booking = request.json
    book_a_class(
        booking["member_id"],
        booking["class_id"],
        booking["booking_date"]
    )

    return jsonify(booking)

@app.route('/cancel-booking/<int:id>', methods=['DELETE'])
def cancel_booking(id):
    cancel_a_booking(id)
    return jsonify({})


if __name__ == "__main__":
    app.run(debug=True)