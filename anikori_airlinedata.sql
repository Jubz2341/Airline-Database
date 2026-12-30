USE Airline;
INSERT INTO AIRPORT (Airport_Code, Name, City, State) VALUES ('YYZ', 'Pearson Airport', 'Toronto', 'ON');
INSERT INTO AIRPORT VALUES ('YTZ', 'Island Airport', 'Toronto', 'ON');
INSERT INTO AIRPORT VALUES ('YQT', 'Thunder Bay Airport', 'Thunder Bay', 'ON');
INSERT INTO AIRPORT VALUES ('YQG', 'Windsor Airport', 'Windsor', 'ON');
INSERT INTO AIRPORT VALUES ('YYC', 'Calgary Airport', 'Calgary', 'AB');

INSERT INTO FLIGHT (Flight_number, Airline, Weekdays) VALUES ('WJ250', 'WestJet', 3);
INSERT INTO FLIGHT VALUES ('WJ261', 'WestJet', 4);
INSERT INTO FLIGHT VALUES ('AC275', 'Air Canada', 2);
INSERT INTO FLIGHT VALUES ('AC300', 'Air Canada', 3);
INSERT INTO FLIGHT VALUES ('AC320', 'Air Canada', 2);
INSERT INTO FLIGHT VALUES ('PA233', 'Porter Airline', 5);
INSERT INTO FLIGHT VALUES ('PA280', 'Porter Airline', 4);

INSERT INTO FLIGHT_LEG (Flight_number, Leg_number, Departure_airport_code, Scheduled_departure_time, Arrival_airport_code, Scheduled_arrival_time) 
VALUES ('WJ250', 1, 'YQG', '08:00:00', 'YYZ', '09:00:00');
INSERT INTO FLIGHT_LEG VALUES ('WJ250', 2, 'YYZ', '12:00:00', 'YYC', '17:00:00');
INSERT INTO FLIGHT_LEG VALUES ('AC275', 1, 'YQT', '10:00:00', 'YYZ', '11:00:00');
INSERT INTO FLIGHT_LEG VALUES ('AC275', 2, 'YYZ', '13:00:00', 'YQG', '14:00:00');
INSERT INTO FLIGHT_LEG VALUES ('PA233', 1, 'YQG', '16:00:00','YYZ', '17:00:00');
INSERT INTO FLIGHT_LEG VALUES ('PA280', 1, 'YYZ', '11:00:00', 'YQG', '12:00:00');

INSERT INTO LEG_INSTANCE (Flight_number, Leg_number, FDate, Num_available_seats, Airplane_id, Departure_airport_code, Departure_time, Arrival_airport_code, Arrival_time) 
VALUES ('WJ250', 1, '2017-01-15', 200, 'Boeing_777', 'YQG', '08:00:00', 'YYZ', '08:50:00');
INSERT INTO LEG_INSTANCE VALUES ('WJ250', 2, '2017-01-15', 200, 'Boeing_777', 'YYZ', '12:30:00', 'YYC', '16:50:00');
INSERT INTO LEG_INSTANCE VALUES ('AC275', 1, '2017-01-10', 60, 'Airbus_200', 'YQT', '10:00:00', 'YYZ', '11:00:00');
INSERT INTO LEG_INSTANCE VALUES ('AC275', 2, '2017-01-10', 60, 'Airbus_200', 'YYZ', '13:00:00', 'YQG', '14:00:00');
INSERT INTO LEG_INSTANCE VALUES ('PA233', 1, '2017-01-30', 120, 'Boeing_737', 'YQG', '16:00:00', 'YYZ', '17:00:00');
INSERT INTO LEG_INSTANCE VALUES ('PA280', 1, '2017-01-20', 120, 'Boeing_737', 'YYZ', '11:00:00', 'YQG', '12:00:00');

INSERT INTO FARE (Flight_number, Fare_code, Amount, Restrictions) 
VALUES ('WJ250', 'F1', 250, 'None');
INSERT INTO FARE VALUES ('WJ250', 'F2', 350, 'None');
INSERT INTO FARE VALUES ('AC275', 'F1', 275, 'Non-refundable');
INSERT INTO FARE VALUES ('AC275', 'F2', 300, 'Non-refundable');
INSERT INTO FARE VALUES ('PA233', 'F3', 150, 'None');
INSERT INTO FARE VALUES ('PA280', 'F3', 150, 'None');

INSERT INTO SEAT_RESERVATION (Flight_number, Leg_number, FDate, Seat_number, Customer_name, Customer_phone) 
VALUES ('WJ250', 1, '2017-01-15', '20A', 'Mariane Mooer', '519-253-3000');
INSERT INTO SEAT_RESERVATION VALUES ('WJ250', 2, '2017-01-15', '13D', 'Mariane Mooer', '519-253-3000');
INSERT INTO SEAT_RESERVATION VALUES ('WJ250', 1, '2017-01-15', '6A',  'Tony Appa', '226-253-4000');
INSERT INTO SEAT_RESERVATION VALUES ('WJ250', 2, '2017-01-15', '7D',  'Tony Appa', '226-253-4000');
INSERT INTO SEAT_RESERVATION VALUES ('WJ250', 1, '2017-01-15', '6B',  'Karen Appa', '226-253-4000');
INSERT INTO SEAT_RESERVATION VALUES ('WJ250', 2, '2017-01-15', '7C',  'Karen Appa', '226-253-4000');
INSERT INTO SEAT_RESERVATION VALUES ('AC275', 1, '2017-01-10', '5C',  'Mark Black', '226-212-5341');
INSERT INTO SEAT_RESERVATION VALUES ('AC275', 2, '2017-01-10', '14B', 'Mark Black', '226-212-5341');
INSERT INTO SEAT_RESERVATION VALUES ('PA233', 1, '2017-01-30', '5A',  'Peter Opo', '519-444-1234');
INSERT INTO SEAT_RESERVATION VALUES ('PA280', 1, '2017-01-20', '16D', 'Chris Natta', '226-123-55553');

COMMIT;
