DROP DATABASE IF EXISTS LibraryManagementSystem;
CREATE DATABASE LibraryManagementSystem;
USE LibraryManagementSystem;

CREATE TABLE Category (
    CategoryID INT NOT NULL PRIMARY KEY,
    Name VARCHAR(80) NOT NULL
);

CREATE TABLE Book (
    ISBN CHAR(13) NOT NULL PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    PublicationYear SMALLINT NOT NULL,
    AvailableCopies INT NOT NULL DEFAULT 0,
    CategoryID INT NOT NULL,

    FOREIGN KEY (CategoryID)
        REFERENCES Category(CategoryID)
);

CREATE TABLE Member (
    MembershipNumber VARCHAR(20) NOT NULL PRIMARY KEY,
    FullName VARCHAR(120) NOT NULL,
    Phone VARCHAR(30) NOT NULL,
    Email VARCHAR(254) NOT NULL,
    JoinDate DATE NOT NULL
);

CREATE TABLE Borrowing (
    MembershipNumber VARCHAR(20) NOT NULL,
    ISBN CHAR(13) NOT NULL,
    BorrowDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,

    PRIMARY KEY (MembershipNumber, ISBN, BorrowDate),

    FOREIGN KEY (MembershipNumber)
        REFERENCES Member (MembershipNumber),

    FOREIGN KEY (ISBN)
        REFERENCES Book(ISBN),

    CHECK (ReturnDate IS NULL OR ReturnDate >= BorrowDate)
);