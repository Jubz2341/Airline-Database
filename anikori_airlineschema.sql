CREATE DATABASE IF NOT EXISTS Airline;
USE Airline;
CREATE TABLE AIRPORT (
Airport_Code VARCHAR(5) NOT NULL,
    Name VARCHAR(50)	NOT NULL,
    City VARCHAR(50),
    State VARCHAR(2),
   CONSTRAINT AIRPORTPK 
   PRIMARY KEY(Airport_code)
    );

CREATE TABLE FLIGHT (
    Flight_number VARCHAR(10) NOT NULL,
    Airline VARCHAR(50) NOT NULL,
    Weekdays INT NOT NULL,
    CONSTRAINT FLIGHTPK
    PRIMARY KEY (Flight_number)
);

CREATE TABLE FLIGHT_LEG (
	Flight_number VARCHAR(10) NOT NULL,
    Leg_number INT NOT NULL,
    Departure_airport_code VARCHAR(10) NOT NULL,
    Scheduled_departure_time TIME NOT NULL,
    Arrival_airport_code VARCHAR(10) NOT NULL,
    Scheduled_arrival_time TIME NOT NULL,
    CONSTRAINT FLIGHT_LEGPK
    PRIMARY KEY (Flight_number, Leg_number),
    CONSTRAINT FLIGHT_LEG_FLIGHTFK
    FOREIGN KEY (Flight_number) REFERENCES FLIGHT(Flight_number),
	CONSTRAINT FLIGHT_LEG_DEPAIRPORTFK
    FOREIGN KEY (Departure_airport_code) REFERENCES AIRPORT(Airport_Code),
    CONSTRAINT FLIGHT_LEG_ARRAIRPORTFK
    FOREIGN KEY (Arrival_airport_code) REFERENCES AIRPORT(Airport_Code)
);

CREATE TABLE LEG_INSTANCE (
    Flight_number VARCHAR(10) NOT NULL,
    Leg_number INT NOT NULL,
    FDate DATE NOT NULL,
    Num_available_seats INT NOT NULL,
    Airplane_id VARCHAR(20) NOT NULL,
    Departure_airport_code VARCHAR(10) NOT NULL,
    Departure_time TIME NOT NULL,
    Arrival_airport_code VARCHAR(10) NOT NULL,
    Arrival_time TIME NOT NULL,
	CONSTRAINT LEG_INSTANCEPK 
    PRIMARY KEY (Flight_number, Leg_number, FDate),
    CONSTRAINT LEG_INSTANCE_FLIGHT_LEGFK
    FOREIGN KEY (Flight_number, Leg_number) REFERENCES FLIGHT_LEG(Flight_number, Leg_number),
    CONSTRAINT LEG_INSTANCE_DEPAIRPORTFK
    FOREIGN KEY (Departure_airport_code) REFERENCES AIRPORT(Airport_Code),
    CONSTRAINT LEG_INSTANCE_ARRAIRPORTFK
    FOREIGN KEY (Arrival_airport_code) REFERENCES AIRPORT(Airport_Code)
);

CREATE TABLE FARE (
    Flight_number VARCHAR(10) NOT NULL,
    Fare_code VARCHAR(10) NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    Restrictions VARCHAR(100),
    CONSTRAINT FAREPK
    PRIMARY KEY (Flight_number, Fare_code),
    CONSTRAINT FARE_FLIGHTFK
    FOREIGN KEY (Flight_number) REFERENCES FLIGHT(Flight_number)
);
CREATE TABLE SEAT_RESERVATION (
    Flight_number VARCHAR(10) NOT NULL,
    Leg_number INT NOT NULL,
    FDate DATE NOT NULL,
    Seat_number VARCHAR(10) NOT NULL,
    Customer_name VARCHAR(50) NOT NULL,
    Customer_phone VARCHAR(15),
	CONSTRAINT SEAT_RESERVATIONPK
    PRIMARY KEY (Flight_number, Leg_number, FDate, Seat_number),
    CONSTRAINT SEAT_RESERVATION_LEG_INSTANCEFK
    FOREIGN KEY (Flight_number, Leg_number, FDate) REFERENCES LEG_INSTANCE(Flight_number, Leg_number, FDate)
);
