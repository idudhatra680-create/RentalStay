-- 1. Users Table
CREATE TABLE Users (
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(150) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    Password NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(25) NULL,
    Role NVARCHAR(20) NOT NULL DEFAULT 'User',
    Status NVARCHAR(20) NOT NULL DEFAULT 'Active',
    ProfileImage NVARCHAR(400) NULL,
    City NVARCHAR(100) NULL,
    State NVARCHAR(100) NULL,
    AboutMe NVARCHAR(500) NULL,
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- 2. Rooms Table (RoomId starts from 101)
CREATE TABLE Rooms (
    RoomId INT IDENTITY(101,1) PRIMARY KEY,
    OwnerId INT NOT NULL FOREIGN KEY REFERENCES Users(UserId),
    Title NVARCHAR(200) NOT NULL,
    RoomType NVARCHAR(50) NULL,
    PricePerNight DECIMAL(18,2) NOT NULL,
    SecurityDeposit DECIMAL(18,2) NULL,
    RoomSize INT NULL,
    Floor NVARCHAR(50) NULL,
    Address NVARCHAR(350) NOT NULL,
    Locality NVARCHAR(150) NULL,
    City NVARCHAR(100) NOT NULL,
    Pincode NVARCHAR(10) NULL,
    Description NVARCHAR(600) NULL,
    ImageUrl NVARCHAR(450) NULL,
    Status NVARCHAR(30) NOT NULL DEFAULT 'Pending',
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- 3. Room Facilities Table
CREATE TABLE RoomFacilities (
    FacilityId INT IDENTITY(1,1) PRIMARY KEY,
    RoomId INT NOT NULL FOREIGN KEY REFERENCES Rooms(RoomId) ON DELETE CASCADE,
    HasWiFi BIT DEFAULT 0,
    HasFurnished BIT DEFAULT 0,
    HasTV BIT DEFAULT 0,
    HasParking BIT DEFAULT 0,
    HasAC BIT DEFAULT 0,
    HasWater BIT DEFAULT 0,
    HasBathroom BIT DEFAULT 0,
    HasPowerBackup BIT DEFAULT 0
);

-- 4. Room Multi-Images Gallery Table
CREATE TABLE RoomImages (
    ImageId INT IDENTITY(1,1) PRIMARY KEY,
    RoomId INT NOT NULL FOREIGN KEY REFERENCES Rooms(RoomId) ON DELETE CASCADE,
    ImageUrl NVARCHAR(450) NOT NULL
);

-- 5. Bookings Table (Starts at 1012)
CREATE TABLE Bookings (
    BookingId INT IDENTITY(1012,1) PRIMARY KEY,
    RoomId INT NOT NULL FOREIGN KEY REFERENCES Rooms(RoomId),
    UserId INT NULL FOREIGN KEY REFERENCES Users(UserId),
    FullName NVARCHAR(150) NOT NULL,
    Email NVARCHAR(150) NOT NULL,
    Phone NVARCHAR(25) NOT NULL,
    MoveInDate DATE NOT NULL,
    BookingStatus NVARCHAR(30) NOT NULL DEFAULT 'Pending',
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- 6. Insert Users
INSERT INTO Users (FullName, Email, Password, Phone, Role, Status, ProfileImage, City, State, AboutMe)
VALUES 
('Admin User', 'admin@rentmaster.com', 'admin123', '+91 98756 45831', 'Admin', 'Active', 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=300&q=80', 'Bangalore', 'Karnataka', 'Administrator'),
('Rohan Mehta', 'rohan.mehta@example.com', 'owner123', '+91 98765 43210', 'Owner', 'Active', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=300&q=80', 'Bangalore', 'Karnataka', 'Property Owner'),
('Priya Sharma', 'priya.sharma@example.com', 'user123', '+91 98765 43211', 'Owner', 'Active', 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=300&q=80', 'Bangalore', 'Karnataka', 'Property Owner'),
('Amit Verma', 'amit.verma@example.com', 'user123', '+91 91234 56789', 'Owner', 'Active', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=300&q=80', 'Bangalore', 'Karnataka', 'Property Owner'),
('Neha Singh', 'neha.singh@example.com', 'user123', '+91 99876 54321', 'Owner', 'Inactive', 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80', 'Bangalore', 'Karnataka', 'Property Owner'),
('Karan Patel', 'karan.patel@example.com', 'user123', '+91 90909 87654', 'Owner', 'Active', 'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?auto=format&fit=crop&w=300&q=80', 'Bangalore', 'Karnataka', 'Property Owner');

-- 7. Insert Rooms (101 to 107)
SET IDENTITY_INSERT Rooms ON;

INSERT INTO Rooms (RoomId, OwnerId, Title, RoomType, PricePerNight, SecurityDeposit, RoomSize, Floor, Address, Locality, City, Pincode, Description, ImageUrl, Status)
VALUES
(101, 2, 'Deluxe Room #101', 'Deluxe Room', 12000, 6000, 120, '1st Floor', '123, 4th Block, Koramangala', 'Koramangala', 'Bangalore', '560034', 'Fully furnished deluxe room with attached bathroom.', 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=600&q=80', 'Approved'),
(102, 2, 'Deluxe Room #102', 'Deluxe Room', 12000, 6000, 120, '1st Floor', 'Koramangala 4th Block, Bangalore', 'Koramangala', 'Bangalore', '560034', 'Spacious deluxe room with balcony and attached bathroom.', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=600&q=80', 'Approved'),
(103, 4, 'Single Room #203', 'Single Room', 8000, 4000, 100, '2nd Floor', 'Indiranagar 100ft Road', 'Indiranagar', 'Bangalore', '560038', 'Single room near metro station.', 'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=600&q=80', 'Pending'),
(104, 5, 'Premium Room #302', 'Premium Room', 15000, 7000, 150, '3rd Floor', 'HSR Layout Sector 2', 'HSR Layout', 'Bangalore', '560102', 'Luxury room with AC, TV, and parking.', 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=600&q=80', 'Approved'),
(105, 6, 'Deluxe Room #405', 'Deluxe Room', 11000, 5000, 120, '4th Floor', 'Whitefield Main Road', 'Whitefield', 'Bangalore', '560066', 'Modern deluxe room near IT park.', 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?auto=format&fit=crop&w=600&q=80', 'Pending'),
(106, 3, 'Single Room #501', 'Single Room', 7500, 3000, 90, '5th Floor', 'BTM Layout 2nd Stage', 'BTM Layout', 'Bangalore', '560076', 'Budget single room with attached bath.', 'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?auto=format&fit=crop&w=600&q=80', 'Rejected'),
(107, 3, 'Comfort Room #402', 'Deluxe Room', 11000, 5000, 130, '4th Floor', 'Jayanagar 7th Block, Bangalore', 'Jayanagar', 'Bangalore', '560082', 'Spacious residential comfort room.', 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=600&q=80', 'Rejected');

SET IDENTITY_INSERT Rooms OFF;

-- 8. Insert Facilities
INSERT INTO RoomFacilities (RoomId, HasWiFi, HasFurnished, HasTV, HasParking, HasAC, HasWater, HasBathroom, HasPowerBackup)
VALUES
(101, 1, 1, 0, 1, 1, 1, 1, 0),
(102, 1, 1, 1, 1, 0, 1, 1, 1),
(103, 1, 0, 0, 1, 0, 1, 1, 0),
(104, 1, 1, 1, 1, 1, 1, 1, 1),
(105, 1, 1, 0, 0, 1, 1, 1, 0),
(106, 1, 0, 0, 0, 0, 1, 1, 0),
(107, 1, 1, 0, 1, 0, 1, 1, 0);

-- 9. Insert Images
INSERT INTO RoomImages (RoomId, ImageUrl)
VALUES
(101, 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=600&q=80'),
(101, 'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=600&q=80'),
(102, 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=600&q=80'),
(102, 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=600&q=80');

-- 10. Insert Bookings
SET IDENTITY_INSERT Bookings ON;

INSERT INTO Bookings (BookingId, RoomId, UserId, FullName, Email, Phone, MoveInDate, BookingStatus)
VALUES
(1012, 107, 2, 'Ravi Kumar', 'ravi.kumar@example.com', '+91 87654 32109', '2024-05-18', 'Cancelled'),
(1013, 104, 5, 'Neha Patel', 'neha.patel@example.com', '+91 99887 66554', '2024-05-20', 'Completed'),
(1014, 103, 4, 'Ankit Verma', 'ankit.verma@example.com', '+91 91234 56789', '2024-05-25', 'Ongoing'),
(1015, 101, 3, 'Priya Sharma', 'priya.sharma@example.com', '+91 98765 43211', '2024-06-01', 'Upcoming');

SET IDENTITY_INSERT Bookings OFF;