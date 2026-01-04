import pymysql
from config import USER, PASSWORD, HOST

def _connect_to_db(db_name):
    cnx = pymysql.connect(
        user=USER,
        password=PASSWORD,
        host=HOST,
        database = db_name
     )
    return cnx

class DbConnectionError(Exception):
    pass


def get_available_classes():
    try:
        db_name = "gym_booking_API"
        db_connection = _connect_to_db(db_name)
        cursor = db_connection.cursor()
        print(f"Connected to DB: {db_name}")


        query = """ SELECT 
        c.class_id,
        c.class_name,
        c.capacity - COUNT(b.booking_id) AS available_bookings,
        c.scheduled_for
        FROM classes AS c
        LEFT JOIN class_bookings AS b
        ON c.class_id = b.class_id
        GROUP BY c.class_id"""

        cursor.execute(query)
        results = cursor.fetchall()

        cursor.close()
        return results

    except Exception:
        raise DbConnectionError("Failed to read DB data")

    finally:
        if db_connection:
            db_connection.close()
            print("DB connection is closed")

def book_a_class(member_id, class_id, booking_date):
    try:
        db_name = "gym_booking_API"
        db_connection = _connect_to_db(db_name)
        cursor = db_connection.cursor()
        print(f"Connected to DB: {db_name}")


        query = """ INSERT INTO class_bookings
         (member_id,
         class_id,
         booking_date)
         VALUES (%s, %s, %s)"""

# (%s, %s, %s) these are placeholders which will be replaced

        cursor.execute(query,(member_id, class_id, booking_date) )
        db_connection.commit()
        print(f"Booking confirmed: Member ID: {member_id}, Class: {class_id} on {booking_date}")

        cursor.close()

    except Exception:
        raise DbConnectionError("Failed to read DB data")

    finally:
        if db_connection:
            db_connection.close()
            print("DB connection is closed")

def cancel_a_booking(booking_id):
    try:
        db_name = "gym_booking_API"
        db_connection = _connect_to_db(db_name)
        cursor = db_connection.cursor()
        print(f"Connected to DB: {db_name}")


        query = """ DELETE FROM class_bookings WHERE booking_id = %s"""

        cursor.execute(query, (booking_id,) )
        db_connection.commit()

        print(f"Booking ID: {booking_id} has been cancelled ")

        cursor.close()


    except Exception:
        raise DbConnectionError("Failed to read DB data")

    finally:
        if db_connection:
            db_connection.close()
            print("DB connection is closed")



if __name__ == "__main__":
    pass