

CREATE TABLE SALESPERSON (
    salesperson_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    contact_info TEXT NOT NULL
);

CREATE TABLE CUSTOMER (
    customer_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    contact_info TEXT NOT NULL
);

CREATE TABLE CAR (
    car_id INTEGER PRIMARY KEY,
    serial_number TEXT UNIQUE NOT NULL,
    model TEXT NOT NULL,
    year INTEGER NOT NULL,
    salesperson_id INTEGER,
    customer_id INTEGER,
    FOREIGN KEY (customer_id) REFERENCES CUSTOMER(customer_id),
    FOREIGN KEY (salesperson_id) REFERENCES SALESPERSON(salesperson_id)
);

CREATE TABLE INVOICE (
    invoice_id INTEGER PRIMARY KEY,
    car_id INTEGER NOT NULL,
    salesperson_id INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    sale_date DATE NOT NULL,
    price FLOAT NOT NULL,
    FOREIGN KEY (salesperson_id) REFERENCES SALESPERSON(salesperson_id),
    FOREIGN KEY (car_id) REFERENCES CAR(car_id),
    FOREIGN KEY (customer_id) REFERENCES CUSTOMER(customer_id)
);

CREATE TABLE SERVICE_TICKET (
    service_ticket_id INTEGER PRIMARY KEY,
    car_id INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    service_date DATE NOT NULL,
    service_details TEXT NOT NULL,
    FOREIGN KEY (car_id) REFERENCES CAR(car_id),
    FOREIGN KEY (customer_id) REFERENCES CUSTOMER(customer_id)
);

CREATE TABLE MECHANIC (
    mechanic_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    specialty TEXT NOT NULL
);

CREATE TABLE CAR_MECHANIC (
    car_mechanic_id INT PRIMARY KEY,
    service_ticket_id INTEGER NOT NULL,
    mechanic_id INTEGER NOT NULL,
    FOREIGN KEY (service_ticket_id) REFERENCES SERVICE_TICKET(service_ticket_id),
    FOREIGN KEY (mechanic_id) REFERENCES MECHANIC(mechanic_id)
);




INSERT INTO SALESPERSON (salesperson_id, name, contact_info) VALUES 
(1, 'Daniel Ocampo', '813-246-3552'),
(2, 'Ana Arcila', '813-777-3993'),
(3, 'Olga Sierra', '813-279-4130'),
(4, 'Diana Gray', '201-449-2953'),
(5, 'Tiara Labelle', '813-324-9889');

INSERT INTO CUSTOMER (customer_id, name, contact_info) VALUES
(1, 'Shanique Monique', '201-424-5453'),
(2, 'Tamika Jackson', '201-944-2954'),
(3, 'LaVelle Corin', '201-499-2592'),
(4, 'Tory Patrice', '201-586-5885'),
(5, 'Yaritza Rodriguez', '813-525-4920');

INSERT INTO CAR (car_id, serial_number, model, year, salesperson_id, customer_id) VALUES
(1, 'VIN24855', 'Toyota Camry', 1998, 1, 1),
(2, 'VIN42829', 'Honda Civic', 1999, 2, 2),
(3, 'VIN12494', 'Buick Townscar', 2001, 3, 3),
(4, 'VIN48192', 'BMW X5', 2004, 4, 4),
(5, 'VIN49240', 'Tesla Model 3', 2019, 5, 5);

INSERT INTO INVOICE (invoice_id, car_id, customer_id, salesperson_id, sale_date, price) VALUES
(1, 1, 1, 1, '2025-05-03', 13000.00),
(2, 2, 2, 2, '2025-05-05', 20000.00),
(3, 3, 3, 3, '2025-05-06', 21000.00),
(4, 4, 4, 4, '2025-05-11', 14000.00),
(5, 5, 5, 5, '2025-05-14', 16500.00);

INSERT INTO MECHANIC (mechanic_id, name, specialty) VALUES
(1, 'Richard Trombone', 'General Service'),
(2, 'Sarah Lombard', 'Engine'),
(3, 'Timothy Smithards', 'Electrical'),
(4, 'Alan Beard', 'Brakes'),
(5, 'Peter Pan', 'Transmission');

INSERT INTO SERVICE_TICKET (service_ticket_id, car_id, customer_id, service_date, service_details) VALUES
(1, 1 ,1, '2025-06-01', 'Oil change'),
(2, 2, 2, '2025-06-03', 'Brake pad replacement'),
(3, 3, 3, '2025-06-11', 'Battery replacement'),
(4, 4, 4, '2025-07-02', 'Tire change'),
(5, 5, 5, '2025-07-05', 'Tire rotation');

INSERT INTO CAR_MECHANIC (car_mechanic_id, service_ticket_id, mechanic_id) VALUES
(1, 1 , 1),
(2, 1, 4),
(3, 2, 2),
(4, 2, 4),
(5, 3, 3);











