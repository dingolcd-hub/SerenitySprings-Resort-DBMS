-- Create the Guests table
CREATE TABLE Guests (
    GuestID INT PRIMARY KEY AUTO_INCREMENT,
    GuestName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15)
);

-- Create the Rooms table
CREATE TABLE Rooms (
    RoomID INT PRIMARY KEY AUTO_INCREMENT,
    RoomNumber VARCHAR(10) NOT NULL,
    RoomType VARCHAR(50) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(20) CHECK (Status IN ('Available', 'Occupied', 'Out of Service'))
);

-- Create the Staff table
CREATE TABLE Staff (
    StaffID INT PRIMARY KEY AUTO_INCREMENT,
    StaffName VARCHAR(100) NOT NULL,
    Position VARCHAR(50) NOT NULL
);

-- Create the Managers table
CREATE TABLE Managers (
    ManagerID INT PRIMARY KEY AUTO_INCREMENT,
    ManagerName VARCHAR(100) NOT NULL
);

-- Create the Bookings table
CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY AUTO_INCREMENT,
    GuestID INT,
    RoomID INT,
    BookingDate DATE NOT NULL,
    CheckInDate DATE NOT NULL,
    CheckOutDate DATE NOT NULL,
    FOREIGN KEY (GuestID) REFERENCES Guests(GuestID) ON DELETE CASCADE,
    FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID) ON DELETE CASCADE
);

-- Create the Housekeeping table
CREATE TABLE Housekeeping (
    HousekeepingID INT PRIMARY KEY AUTO_INCREMENT,
    RoomID INT,
    StaffID INT,
    ServiceDate DATE NOT NULL,
    FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID) ON DELETE CASCADE,
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID) ON DELETE CASCADE
);

-- Create the Payments table
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    BookingID INT,
    PaymentDate DATE NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID) ON DELETE CASCADE
);

-- Create the Services table
CREATE TABLE Services (
    ServiceID INT PRIMARY KEY AUTO_INCREMENT,
    ServiceName VARCHAR(100) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL
);




INSERT INTO Guests (GuestName, Email, Phone) VALUES
('John Doe', 'john.doe@example.com', '123-456-7890'),
('Jane Smith', 'jane.smith@example.com', '098-765-4321'),
('Michael Johnson', 'michael.j@example.com', '111-222-3333'),
('Emily Brown', 'emily.brown@example.com', '444-555-6666'),
('Sarah Davis', 'sarah.davis@example.com', '777-888-9999');

INSERT INTO Rooms (RoomNumber, RoomType, Price, Status) VALUES
('101', 'Single', 100.00, 'Available'),
('102', 'Double', 150.00, 'Occupied'),
('103', 'Suite', 250.00, 'Available'),
('104', 'Deluxe', 200.00, 'Out of Service'),
('105', 'Single', 110.00, 'Available');

INSERT INTO Staff (StaffName, Position) VALUES
('Alice Johnson', 'Receptionist'),
('Bob Smith', 'Housekeeper'),
('Charlie Brown', 'Manager'),
('Diana Prince', 'Concierge'),
('Edward Smith', 'Bellboy');

INSERT INTO Managers (ManagerName) VALUES
('George Williams'),
('Hannah Wilson'),
('Ian Taylor'),
('Julia Evans'),
('Kevin White');

INSERT INTO Bookings (GuestID, RoomID, BookingDate, CheckInDate, CheckOutDate) VALUES
(1, 1, '2024-01-01', '2024-01-05', '2024-01-10'),
(2, 2, '2024-01-02', '2024-01-06', '2024-01-12'),
(3, 3, '2024-01-03', '2024-01-07', '2024-01-14'),
(4, 4, '2024-01-04', '2024-01-08', '2024-01-15'),
(5, 5, '2024-01-05', '2024-01-09', '2024-01-16');

INSERT INTO Housekeeping (RoomID, StaffID, ServiceDate) VALUES
(1, 2, '2024-01-01'),
(2, 2, '2024-01-06'),
(3, 1, '2024-01-07'),
(4, 3, '2024-01-08'),
(5, 4, '2024-01-09');

INSERT INTO Payments (BookingID, PaymentDate, Amount) VALUES
(1, '2024-01-01', 500.00),
(2, '2024-01-02', 900.00),
(3, '2024-01-03', 350.00),
(4, '2024-01-04', 600.00),
(5, '2024-01-05', 880.00);

INSERT INTO Services (ServiceName, Price) VALUES
('Room Service', 25.00),
('Laundry', 15.00),
('Spa', 100.00),
('Airport Shuttle', 50.00),
('Breakfast', 20.00);