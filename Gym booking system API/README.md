# Assignment 4

## Gym Booking API System

In this assignment, I decided to use my database from my previous assignment to create a gym class booking system, which uses a GET endpoint to retrieve data, display it to the user, and gives the user a choice in whether they would like to book (POST) or cancel (DELETE) any of their bookings. This project is useful as it prevents any double bookings, as it keeps track of the availability of each class. Overall, this project makes it easier to manage bookings in a simple and user friendly way.

#### Installing and using packages 

Before starting, I chose to create a virtual environment. 

I then installed the following packages:

Flask:
```
pip install flask 
```
Pymysql

```
pip install pymysql
```
Requests 
```
pip install requests
```
#### Running API endpoints

I ran app.py which presented the url: http://127.0.0.1:5000

- I used GET to retrieve available classes from the database. I then used the endpoint /availability to store this information and ran it in my browser. It displayed the availability, class ID, class name and the timing.

- I used POST to book a class. I used the endpoint /add-booking which sends a new booking to the database.

- I used DELETE to cancel a booking. I used /cancel-booking/<booking_id>.
#### Database 

I used a gym booking database that has 3 tables which have primary and foreign keys, relating to each other.

#### The main code 

##### Config file 
The config file stores the host, user and password. This allows any sensitive information from being exposed. 

##### Db_utils file
The db_utils file contains 3 functions which carry out different queries. 

- I first imported pymysql to use with my _connect_to_db(db_name) function. This establishes a connection to the database. 

- Get_available_classes() uses the query I wrote to select the classes, available spots and the date and time. 

- book_a_class(member_id,class_id,booking_date) uses the query inserted to add a booking.

- cancel_a_booking(booking_id) uses the query inserted to cancel a booking.

I made sure to use try, except exception handling to be informed in whether the database could be retrieved or not and to handle any errors.

##### App.py file
This file contains 3 different endpoints: GET, POST, DELETE.

##### Main.py file
This is the client side that creates the interactivity and merges everything together. 

I used four functions at the start to display the data in a presentable way. The first function displays the list of classes and prints it in a table making it more readable. 

The second function sends a GET request, the third one sends a POST request and the fourth sends a DELETE request.

The run() function is what ties everything together. It prints a welcome header at the start and is followed with "Would you like to book a class (y/n) ? I added .lower() at the end so the input is always converted to prevent any errors. 

The programme fetches and displays the data in a table and prompts the user to type in its member ID and the class ID of their choice. 

It then sends a booking request, and adds it to the database and updates availability, (however this is not displayed in the console).

It then gives the choice to the user in whether they want to cancel their booking y/n. which prompts users to enter their booking id, or if n is inputted it is passed and the message "See you soon!" is displayed.

#### How to run the code 

When all the packages have been installed:
- ensure that the coonfig files contain the host, user and password information. 
- Next run app.py, it should display the url in the python console. 
- Next run main.py which will display interactive questions for the user.






