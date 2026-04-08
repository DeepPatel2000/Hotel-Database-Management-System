USE [master]
GO

/****** Object:  Database [HotelMDatabse3]    Script Date: 2022-12-04 12:38:17 PM ******/
if exists (select * from sysdatabases where name='HotelDatabase3')
		drop database HotelDatabase3
go

DECLARE @device_directory NVARCHAR(520)
SELECT @device_directory = SUBSTRING(filename, 1, CHARINDEX(N'master.mdf', LOWER(filename)) - 1)
FROM master.dbo.sysaltfiles WHERE dbid = 1 AND fileid = 1

EXECUTE (N'CREATE DATABASE HotelDatabase3
  ON PRIMARY (NAME = N''HotelDatabase3'', FILENAME = N''' + @device_directory + N'HotelDatabase3.mdf'')
  LOG ON (NAME = N''HotelDatabase3_log'',  FILENAME = N''' + @device_directory + N'HotelDatabase3.ldf'')')
go

if CAST(SERVERPROPERTY('ProductMajorVersion') AS INT)<12 
BEGIN
  exec sp_dboption 'HotelDatabase3','trunc. log on chkpt.','true'
  exec sp_dboption 'HotelDatabase3','select into/bulkcopy','true'
END
ELSE ALTER DATABASE HotelDatabase3 SET RECOVERY SIMPLE WITH NO_WAIT
GO

IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [HotelDatabase3].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO

ALTER DATABASE [HotelDatabase3] SET ANSI_NULL_DEFAULT OFF 
GO

ALTER DATABASE [HotelDatabase3] SET ANSI_NULLS OFF 
GO

ALTER DATABASE [HotelDatabase3] SET ANSI_PADDING OFF 
GO

ALTER DATABASE [HotelDatabase3] SET ANSI_WARNINGS OFF 
GO

ALTER DATABASE [HotelDatabase3] SET ARITHABORT OFF 
GO

ALTER DATABASE [HotelDatabase3] SET AUTO_CLOSE OFF 
GO

ALTER DATABASE [HotelDatabase3] SET AUTO_SHRINK OFF 
GO

ALTER DATABASE [HotelDatabase3] SET AUTO_UPDATE_STATISTICS ON 
GO

ALTER DATABASE [HotelDatabase3] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO

ALTER DATABASE [HotelDatabase3] SET CURSOR_DEFAULT  GLOBAL 
GO

ALTER DATABASE [HotelDatabase3] SET CONCAT_NULL_YIELDS_NULL OFF 
GO

ALTER DATABASE [HotelDatabase3] SET NUMERIC_ROUNDABORT OFF 
GO

ALTER DATABASE [HotelDatabase3] SET QUOTED_IDENTIFIER OFF 
GO

ALTER DATABASE [HotelDatabase3] SET RECURSIVE_TRIGGERS OFF 
GO

ALTER DATABASE [HotelDatabase3] SET  DISABLE_BROKER 
GO

ALTER DATABASE [HotelDatabase3] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO

ALTER DATABASE [HotelDatabase3] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO

ALTER DATABASE [HotelDatabase3] SET TRUSTWORTHY OFF 
GO

ALTER DATABASE [HotelDatabase3] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO

ALTER DATABASE [HotelDatabase3] SET PARAMETERIZATION SIMPLE 
GO

ALTER DATABASE [HotelDatabase3] SET READ_COMMITTED_SNAPSHOT OFF 
GO

ALTER DATABASE [HotelDatabase3] SET HONOR_BROKER_PRIORITY OFF 
GO

ALTER DATABASE [HotelDatabase3] SET RECOVERY SIMPLE 
GO

ALTER DATABASE [HotelDatabase3] SET  MULTI_USER 
GO

ALTER DATABASE [HotelDatabase3] SET PAGE_VERIFY CHECKSUM  
GO

ALTER DATABASE [HotelDatabase3] SET DB_CHAINING OFF 
GO

ALTER DATABASE [HotelDatabase3] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO

ALTER DATABASE [HotelDatabase3] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO

ALTER DATABASE [HotelDatabase3] SET DELAYED_DURABILITY = DISABLED 
GO

ALTER DATABASE [HotelDatabase3] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO

ALTER DATABASE [HotelDatabase3] SET QUERY_STORE = OFF
GO

ALTER DATABASE [HotelDatabase3] SET  READ_WRITE 
GO


/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Bill]    Script Date: 2022-12-04 2:54:19 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Bill" ;

CREATE TABLE [dbo].[Bill](
	[Bill_ID] [int] IDENTITY(1,1) NOT NULL,
	[Customer_ID] [int] NULL,
	[Supplier_ID] [int] NULL,
 CONSTRAINT [PK_Bill] PRIMARY KEY CLUSTERED 
(
	[Bill_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Bill]  ADD FOREIGN KEY([Customer_ID])
REFERENCES [dbo].[Customer] ([Customer_ID])
GO

ALTER TABLE [dbo].[Bill]  ADD FOREIGN KEY([Supplier_ID])
REFERENCES [dbo].[Suppliers] ([Supplier_ID])
GO


/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Booking]    Script Date: 2022-12-04 2:54:52 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo".Booking ;


CREATE TABLE [dbo].[Booking](
	[Booking_ID] [int] IDENTITY(1,1) NOT NULL,
	[Booking_Date] [datetime] NOT NULL,
	[CheckIN] [datetime] NOT NULL,
	[CheckOUT] [datetime] NOT NULL,
	[Booking_Method] [varchar](50) NULL,
	[Customer_ID] [int] NOT NULL,
	[Employee_ID] [int] NOT NULL,
	[Hotel_ID] [int] NOT NULL,
	[Room_ID] [int] NOT NULL,
	[Booking_Amount] [decimal](18, 0) NOT NULL,
 CONSTRAINT [PK_Booking] PRIMARY KEY CLUSTERED 
(
	[Booking_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Booking]  ADD FOREIGN KEY([Customer_ID])
REFERENCES [dbo].[Customer] ([Customer_ID])
GO


ALTER TABLE [dbo].[Booking] ADD FOREIGN KEY([Employee_ID])
REFERENCES [dbo].[Employee] ([Employee_ID])
GO



ALTER TABLE [dbo].[Booking]  ADD FOREIGN KEY([Hotel_ID])
REFERENCES [dbo].[Hotel] ([Hotel_ID])
GO


ALTER TABLE [dbo].[Booking] ADD FOREIGN KEY([Room_ID])
REFERENCES [dbo].[Room] ([Room_ID])
GO



/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Customer]    Script Date: 2022-12-04 2:55:23 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Customer" ;

CREATE TABLE [dbo].[Customer](
	[Customer_ID] [int] IDENTITY(1,1) NOT NULL,
	[Customer_FName] [varchar](50) NOT NULL,
	[Customer_LName] [varchar](50) NOT NULL,
	[Customer_Email] [varchar](50) NULL,
	[Customer_PhoneNumber] [varchar] (50) NULL,
	[Customer_Region] [varchar](50) NULL,
	[Booking_ID] [int] NOT NULL,
	[Hotel_ID] [int] NOT NULL,
 CONSTRAINT [PK_Customer] PRIMARY KEY CLUSTERED 
(
	[Customer_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Customer] ADD FOREIGN KEY([Hotel_ID])
REFERENCES [dbo].[Hotel] ([Hotel_ID])
GO



/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Department]    Script Date: 2022-12-04 2:56:33 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Department" ;


CREATE TABLE [dbo].[Department](
	[Department_ID] [int] IDENTITY(1,1) NOT NULL,
	[Department_Name] [varchar](50) NOT NULL,
	[Department_Description] [varchar](150) NOT NULL,
 CONSTRAINT [PK_Department] PRIMARY KEY CLUSTERED 
(
	[Department_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Employee]    Script Date: 2022-12-04 2:56:48 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Employee" ;


CREATE TABLE [dbo].[Employee](
	[Employee_ID] [int] IDENTITY(1,1) NOT NULL,
	[Employee_FName] [varchar](50) NOT NULL,
	[Employee_LName] [varchar](50) NOT NULL,
	[Employee_Email] [varchar](50) NOT NULL,
	[Employee_PhoneNumber] [varchar] (50) NULL,
	[Employee_Rating] [int] NULL,
	[Employee_HireDate] [date] NULL,
	[Department_ID] [int] NOT NULL,
	[Hotel_ID] [int] NOT NULL,
	[Facility_ID] [int] NOT NULL,
 CONSTRAINT [PK_Employee] PRIMARY KEY CLUSTERED 
(
	[Employee_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Employee]  ADD FOREIGN KEY([Department_ID])
REFERENCES [dbo].[Department] ([Department_ID])
GO


ALTER TABLE [dbo].[Employee] ADD FOREIGN KEY([Facility_ID])
REFERENCES [dbo].[Facilities] ([Facility_ID])
GO


ALTER TABLE [dbo].[Employee] ADD FOREIGN KEY([Hotel_ID])
REFERENCES [dbo].[Hotel] ([Hotel_ID])
GO



/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Facilities]    Script Date: 2022-12-04 2:57:09 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Facilities" ;


CREATE TABLE [dbo].[Facilities](
	[Facility_ID] [int] IDENTITY(1,1) NOT NULL,
	[Hotel_ID] [int] NOT NULL,
	[Facility_Type] [varchar](50) NOT NULL,
	[Field] [varchar](100) NOT NULL,
 CONSTRAINT [PK_Facilities] PRIMARY KEY CLUSTERED 
(
	[Facility_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Facilities]  ADD FOREIGN KEY([Hotel_ID])
REFERENCES [dbo].[Hotel] ([Hotel_ID])
GO


/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Hotel]    Script Date: 2022-12-04 2:57:33 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Hotel" ;


CREATE TABLE [dbo].[Hotel](
	[Hotel_ID] [int] IDENTITY(1,1) NOT NULL,
	[Hotel_Name] [varchar](50) NOT NULL,
	[Hotel_ContactNumber] [varchar] (50) NOT NULL,
	[Hotel_Location] [varchar](50) NOT NULL,
	[Hotel_Description] [varchar](250) NOT NULL,
	[Chain_ID] [int] NOT NULL,
 CONSTRAINT [PK_Hotel] PRIMARY KEY CLUSTERED 
(
	[Hotel_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Hotel]  ADD FOREIGN KEY([Chain_ID])
REFERENCES [dbo].[Hotel_Chain] ([Chain_ID])
GO


/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Hotel_Chain]    Script Date: 2022-12-04 2:58:15 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Hotel_Chain" ;


CREATE TABLE [dbo].[Hotel_Chain](
	[Chain_ID] [int] IDENTITY(1,1) NOT NULL,
	[Chain_Name] [varchar](50) NOT NULL,
	[Chain_Website] [varchar](100) NULL,
	[Chain_ContactNumber] [varchar] (50) NULL,
 CONSTRAINT [PK_Hotel_Chain] PRIMARY KEY CLUSTERED 
(
	[Chain_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Hotel_Service]    Script Date: 2022-12-04 2:58:36 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Hotel_Service" ;

CREATE TABLE [dbo].[Hotel_Service](
	[Hotel_Service_ID] [int] IDENTITY(1,1) NOT NULL,
	[Service_Name] [varchar](100) NOT NULL,
	[Service_Type] [varchar](50) NOT NULL,
	[Employee_ID] [int] NOT NULL,
	[Hotel_ID] [int] NOT NULL,
 CONSTRAINT [PK_Hotel_Service] PRIMARY KEY CLUSTERED 
(
	[Hotel_Service_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Hotel_Service] ADD FOREIGN KEY([Employee_ID])
REFERENCES [dbo].[Employee] ([Employee_ID])
GO



ALTER TABLE [dbo].[Hotel_Service] ADD FOREIGN KEY([Hotel_ID])
REFERENCES [dbo].[Hotel] ([Hotel_ID])
GO


/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Invoice]    Script Date: 2022-12-04 2:58:50 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Invoice" ;

CREATE TABLE [dbo].[Invoice](
	[Invoice_ID] [int] IDENTITY(1,1) NOT NULL,
	[Invoice_Date] [date] NULL,
	[ProductCost] [decimal](18, 0) NULL,
	[Hotel_ID] [int] NULL,
	[Supplier_ID] [int] NULL,
 CONSTRAINT [PK_Invoice] PRIMARY KEY CLUSTERED 
(
	[Invoice_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Invoice] ADD FOREIGN KEY([Hotel_ID])
REFERENCES [dbo].[Hotel] ([Hotel_ID])
GO


ALTER TABLE [dbo].[Invoice]  ADD FOREIGN KEY([Supplier_ID])
REFERENCES [dbo].[Suppliers] ([Supplier_ID])
GO


/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Payment]    Script Date: 2022-12-04 2:59:06 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Payment" ;


CREATE TABLE [dbo].[Payment](
	[Payment_ID] [int] IDENTITY(1,1) NOT NULL,
	[Payment_Date] [date] NOT NULL,
	[Payment_Type] [varchar](50) NOT NULL,
	[Payment_Total] [decimal](18, 0) NOT NULL,
	[Room_ID] [int] NOT NULL,
	[Customer_ID] [int] NOT NULL,
 CONSTRAINT [PK_Payment] PRIMARY KEY CLUSTERED 
(
	[Payment_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Payment]  ADD FOREIGN KEY([Customer_ID])
REFERENCES [dbo].[Customer] ([Customer_ID])
GO


ALTER TABLE [dbo].[Payment]  ADD FOREIGN KEY([Room_ID])
REFERENCES [dbo].[Room] ([Room_ID])
GO


/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Room]    Script Date: 2022-12-04 2:59:18 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Room" ;


CREATE TABLE [dbo].[Room](
	[Room_ID] [int] IDENTITY(1,1) NOT NULL,
	[Room_Number] [int] NOT NULL,
	[Hotel_ID] [int] NOT NULL,
	[Room_Type_ID] [int] NOT NULL,
	[Room_Price] [decimal](18, 0) NOT NULL,
 CONSTRAINT [PK_Room] PRIMARY KEY CLUSTERED 
(
	[Room_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Room] ADD FOREIGN KEY([Hotel_ID])
REFERENCES [dbo].[Hotel] ([Hotel_ID])
GO


ALTER TABLE [dbo].[Room]  ADD FOREIGN KEY([Room_Type_ID])
REFERENCES [dbo].[Room_Type] ([Room_Type_ID])
GO


ALTER TABLE [dbo].[Room]  ADD FOREIGN KEY([Room_Price])
REFERENCES [dbo].[Room_Price] ([Room_Price])
GO

/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Room_Price]    Script Date: 2022-12-04 2:59:32 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Room_Price" ;

CREATE TABLE [dbo].[Room_Price](
	[Room_Price] [decimal](18, 0) IDENTITY(1,1) NOT NULL,
	[Room_Type_ID] [int] NOT NULL,
	[Booking_Date] [datetime] NULL,
 CONSTRAINT [PK_Room_Price] PRIMARY KEY CLUSTERED 
(
	[Room_Price] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Room_Price]  ADD FOREIGN KEY([Room_Type_ID])
REFERENCES [dbo].[Room_Type] ([Room_Type_ID])
GO


/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Room_Type]    Script Date: 2022-12-04 2:59:45 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Room_Type" ;


CREATE TABLE [dbo].[Room_Type](
	[Room_Type_ID] [int] IDENTITY(1,1) NOT NULL,
	[Room_Type_Name] [varchar](50) NOT NULL,
	[Room_Size] [int] NOT NULL,
	[Room_Type_Description] [varchar](100) NOT NULL,
 CONSTRAINT [PK_Room_Type] PRIMARY KEY CLUSTERED 
(
	[Room_Type_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/*=*/
USE [HotelDatabase3]
GO

/****** Object:  Table [dbo].[Suppliers]    Script Date: 2022-12-04 2:59:57 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

DROP TABLE IF EXISTS "HotelDatabase3"."dbo"."Suppliers" ;

CREATE TABLE [dbo].[Suppliers](
	[Supplier_ID] [int] IDENTITY(1,1) NOT NULL,
	[Supplier_Name] [varchar](50) NOT NULL,
	[Supplier_ContactNumber] [varchar] (50) NULL,
	[Supplier_Email] [varchar](50) NULL,
	[Supplier_ProductType] [varchar](50) NOT NULL,
	[Chain_ID] [int] NOT NULL,
	[Hotel_ID] [int] NOT NULL,
	[Facility_ID] [int] NOT NULL,
 CONSTRAINT [PK_Suppliers] PRIMARY KEY CLUSTERED 
(
	[Supplier_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Suppliers]  ADD FOREIGN KEY([Facility_ID])
REFERENCES [dbo].[Facilities] ([Facility_ID])
GO


ALTER TABLE [dbo].[Suppliers]  ADD FOREIGN KEY([Hotel_ID])
REFERENCES [dbo].[Hotel] ([Hotel_ID])
GO


ALTER TABLE [dbo].[Suppliers] ADD FOREIGN KEY([Chain_ID])
REFERENCES [dbo].[Hotel_Chain] ([Chain_ID])
GO




SET IDENTITY_INSERT Customer ON
INSERT INTO Customer (Customer_ID, Customer_FName, Customer_LName, Customer_Email, Customer_PhoneNumber, Customer_Region, Booking_ID, Hotel_ID)
VALUES (1, 'Deep', 'Patel', 'deep3645@gmail.com', '819-665-2478', 'Ottawa(Canada)', 1, 1)
INSERT INTO Customer (Customer_ID, Customer_FName, Customer_LName, Customer_Email, Customer_PhoneNumber, Customer_Region, Booking_ID, Hotel_ID)
VALUES (2, 'Naruto', 'Uzumaki', 'naruto1hokage@gmail.com', NULL, 'Toronto(Canada)', 2, 1)
INSERT INTO Customer (Customer_ID, Customer_FName, Customer_LName, Customer_Email, Customer_PhoneNumber, Customer_Region, Booking_ID, Hotel_ID)
VALUES (3, 'Naim', 'Arnifrid', NULL, '135-468-8467', 'Edinburgh(Scotland)', 3, 2)
INSERT INTO Customer (Customer_ID, Customer_FName, Customer_LName, Customer_Email, Customer_PhoneNumber, Customer_Region, Booking_ID, Hotel_ID)
VALUES (4, 'Judith', 'Avksenti', 'JAvksenti123@gmail.com', '613-445-8467', 'Vancouver(Canada)', 4, 1)
INSERT INTO Customer (Customer_ID, Customer_FName, Customer_LName, Customer_Email, Customer_PhoneNumber, Customer_Region, Booking_ID, Hotel_ID)
VALUES (5, 'Jeanette', 'Moira', 'Moira_Jeanette@gmail.com', '613-849-1357', 'New York(USA)', 5, 2)
INSERT INTO Customer (Customer_ID, Customer_FName, Customer_LName, Customer_Email, Customer_PhoneNumber, Customer_Region, Booking_ID, Hotel_ID)
VALUES (6, 'Manoj', 'Theodotos', 'Theodotos_M513@gmail.com', '156-484-6564', 'Chicago(USA)', 6, 3)
INSERT INTO Customer (Customer_ID, Customer_FName, Customer_LName, Customer_Email, Customer_PhoneNumber, Customer_Region, Booking_ID, Hotel_ID)
VALUES (7, 'Satoru', 'Gojou', 'thegoat1@gmail.com', NULL, 'Tokyo(Japan)', 7, 3)
INSERT INTO Customer (Customer_ID, Customer_FName, Customer_LName, Customer_Email, Customer_PhoneNumber, Customer_Region, Booking_ID, Hotel_ID)
VALUES (8, 'Eren', 'Yeager', NULL, NULL, NULL, 8, 2)
INSERT INTO Customer (Customer_ID, Customer_FName, Customer_LName, Customer_Email, Customer_PhoneNumber, Customer_Region, Booking_ID, Hotel_ID)
VALUES (9, 'Kurisu', 'Makise', 'bestgirl@gmail.com', NULL , NULL, 9, 3)
INSERT INTO Customer (Customer_ID, Customer_FName, Customer_LName, Customer_Email, Customer_PhoneNumber, Customer_Region, Booking_ID, Hotel_ID)
VALUES (10, 'Peter', 'Griffin', NULL, '613-666-6969', 'Quahog(USA)', 10, 2)
INSERT INTO Customer (Customer_ID, Customer_FName, Customer_LName, Customer_Email, Customer_PhoneNumber, Customer_Region, Booking_ID, Hotel_ID)
VALUES (11, 'Bob', 'Belcher', 'BobsBugers@gmail.com', '446-484-9832', 'Seymours Bay(USA)', 11, 1)
SET IDENTITY_INSERT Customer OFF



SET IDENTITY_INSERT Hotel ON
INSERT INTO Hotel (Hotel_ID, Hotel_Name, Hotel_Location, Hotel_ContactNumber, Hotel_Description, Chain_ID)
VALUES (1, 'Happy Mornings Hotel', 'New Zealand', '613-525-4674', 'Enjoy the peace and quiet with a wonderful panoramic view at Happy Mornings Hotel.', 1)
INSERT INTO Hotel (Hotel_ID, Hotel_Name, Hotel_Location, Hotel_ContactNumber, Hotel_Description, Chain_ID)
VALUES (2, 'La Parisienne', 'Rome', '849-984-1345', 'Hotel Raganelli is strategically located, less than 3 km away from Vatican City. Well connected by public transport.', 1)
INSERT INTO Hotel (Hotel_ID, Hotel_Name, Hotel_Location, Hotel_ContactNumber, Hotel_Description, Chain_ID)
VALUES (3, 'The Arctic Club', 'Great Barrier Reef', '315-658-4184', 'A block from the beach, Best Western Plus Condado Palm Inn & Suites offers complimentary continental breakfast, a sun terrace with 24-hour heated swimming pool.', 1)
SET IDENTITY_INSERT Hotel OFF



SET IDENTITY_INSERT Booking ON
INSERT INTO Booking (Booking_ID, Booking_Date, CheckIN, CheckOUT, Booking_Method, Customer_ID, Employee_ID, Hotel_ID, Room_ID, Booking_Amount)
VALUES (1, '2022-12-01', '2022-12-20', '2022-12-25', 'Website', 1, 1, 1, 1, 15320)
INSERT INTO Booking (Booking_ID, Booking_Date, CheckIN, CheckOUT, Booking_Method, Customer_ID, Employee_ID, Hotel_ID, Room_ID, Booking_Amount)
VALUES (2, '2022-11-17', '2022-11-19', '2022-11-25', 'APP', 2, 2, 1, 2, 1900)
INSERT INTO Booking (Booking_ID, Booking_Date, CheckIN, CheckOUT, Booking_Method, Customer_ID, Employee_ID, Hotel_ID, Room_ID, Booking_Amount)
VALUES (3, '2022-09-17', '2022-10-09', '2022-10-25', 'Website', 3, 2, 2, 3, 10000)
INSERT INTO Booking (Booking_ID, Booking_Date, CheckIN, CheckOUT, Booking_Method, Customer_ID, Employee_ID, Hotel_ID, Room_ID, Booking_Amount)
VALUES (4, '2022-11-17', '2022-11-20', '2022-12-28', NULL, 4, 1, 1, 4, 12000)
INSERT INTO Booking (Booking_ID, Booking_Date, CheckIN, CheckOUT, Booking_Method, Customer_ID, Employee_ID, Hotel_ID, Room_ID, Booking_Amount)
VALUES (5, '2022-01-15', '2022-12-25', '2023-01-04', 'Website', 5, 3, 2, 5, 25000)
INSERT INTO Booking (Booking_ID, Booking_Date, CheckIN, CheckOUT, Booking_Method, Customer_ID, Employee_ID, Hotel_ID, Room_ID, Booking_Amount)
VALUES (6, '2022-12-17', '2023-04-20', '2022-04-30', 'APP', 6, 3, 3, 6, 19000)
INSERT INTO Booking (Booking_ID, Booking_Date, CheckIN, CheckOUT, Booking_Method, Customer_ID, Employee_ID, Hotel_ID, Room_ID, Booking_Amount)
VALUES (7, '2022-08-10', '2023-06-10', '2023-06-25', 'Website', 7, 1, 3, 7, 25000)
INSERT INTO Booking (Booking_ID, Booking_Date, CheckIN, CheckOUT, Booking_Method, Customer_ID, Employee_ID, Hotel_ID, Room_ID, Booking_Amount)
VALUES (8, '2022-09-14', '2023-12-12', '2023-12-25', 'Website', 8, 2, 2, 8, 12305)
INSERT INTO Booking (Booking_ID, Booking_Date, CheckIN, CheckOUT, Booking_Method, Customer_ID, Employee_ID, Hotel_ID, Room_ID, Booking_Amount)
VALUES (9, '2022-03-17', '2022-06-20', '2022-07-25', 'Website', 9, 2, 3, 9, 40000)
INSERT INTO Booking (Booking_ID, Booking_Date, CheckIN, CheckOUT, Booking_Method, Customer_ID, Employee_ID, Hotel_ID, Room_ID, Booking_Amount)
VALUES (10, '2022-01-25', '2022-07-20', '2022-09-25', NULL, 10, 1, 2, 10, 50000)
INSERT INTO Booking (Booking_ID, Booking_Date, CheckIN, CheckOUT, Booking_Method, Customer_ID, Employee_ID, Hotel_ID, Room_ID, Booking_Amount)
VALUES (11, '2022-06-19', '2022-12-20', '2022-12-28', 'Website', 11, 1, 1, 11, 32560)
SET IDENTITY_INSERT Booking OFF


SET IDENTITY_INSERT Room_Type ON
INSERT INTO Room_Type (Room_Type_ID, Room_Type_Name, Room_Size, Room_Type_Description)
VALUES (1, 'Small', 2, 'Room has one wash room and 2 Signle Beds')
INSERT INTO Room_Type (Room_Type_ID, Room_Type_Name, Room_Size, Room_Type_Description)
VALUES (2, 'Family Size', 4, 'Room has one wash room and 2 Queens Beds')
INSERT INTO Room_Type (Room_Type_ID, Room_Type_Name, Room_Size, Room_Type_Description)
VALUES (3, 'Medium', 4, 'Room has two wash room and 2 Queens Beds')
INSERT INTO Room_Type (Room_Type_ID, Room_Type_Name, Room_Size, Room_Type_Description)
VALUES (4, 'Large', 5, 'Room has two wash room and 2 Queens Beds + 1 Signle Bed')
INSERT INTO Room_Type (Room_Type_ID, Room_Type_Name, Room_Size, Room_Type_Description)
VALUES (5, 'Luxury', 6, 'Room has two wash room and 3 Queens Beds')
SET IDENTITY_INSERT Room_Type OFF

SET IDENTITY_INSERT Room_Price ON
INSERT INTO Room_Price (Room_Type_ID, Booking_Date, Room_Price)
VALUES (1, NULL, 950)
INSERT INTO Room_Price (Room_Type_ID, Booking_Date, Room_Price)
VALUES (2, NULL, 2000)
INSERT INTO Room_Price (Room_Type_ID, Booking_Date, Room_Price)
VALUES (3, NULL, 6000)
INSERT INTO Room_Price (Room_Type_ID, Booking_Date, Room_Price)
VALUES (4, NULL, 8000)
INSERT INTO Room_Price (Room_Type_ID, Booking_Date, Room_Price)
VALUES (5, NULL, 10000)
SET IDENTITY_INSERT Room_Price OFF

SET IDENTITY_INSERT Room ON
INSERT INTO Room (Room_ID, Room_Type_ID, Room_Number, Hotel_ID, Room_Price)
VALUES (1, 5, 123, 1 ,10000)
INSERT INTO Room (Room_ID, Room_Type_ID, Room_Number, Hotel_ID, Room_Price)
VALUES (2, 1, 100, 1 ,950)
INSERT INTO Room (Room_ID, Room_Type_ID, Room_Number, Hotel_ID, Room_Price)
VALUES (3, 2, 350, 2 ,2000)
INSERT INTO Room (Room_ID, Room_Type_ID, Room_Number, Hotel_ID, Room_Price)
VALUES (4, 4, 450, 1 ,8000)
INSERT INTO Room (Room_ID, Room_Type_ID, Room_Number, Hotel_ID, Room_Price)
VALUES (5, 5, 950, 2 ,10000)
INSERT INTO Room (Room_ID, Room_Type_ID, Room_Number, Hotel_ID, Room_Price)
VALUES (6, 5, 1111, 3 ,10000)
INSERT INTO Room (Room_ID, Room_Type_ID, Room_Number, Hotel_ID, Room_Price)
VALUES (7, 3, 850, 3 ,6000)
INSERT INTO Room (Room_ID, Room_Type_ID, Room_Number, Hotel_ID, Room_Price)
VALUES (8, 4, 451, 2 ,8000)
INSERT INTO Room (Room_ID, Room_Type_ID, Room_Number, Hotel_ID, Room_Price)
VALUES (9, 5, 654, 3 ,10000)
INSERT INTO Room (Room_ID, Room_Type_ID, Room_Number, Hotel_ID, Room_Price)
VALUES (10, 5, 416, 2 ,10000)
INSERT INTO Room (Room_ID, Room_Type_ID, Room_Number, Hotel_ID, Room_Price)
VALUES (11, 5, 798, 1 ,10000)
SET IDENTITY_INSERT Room OFF


SET IDENTITY_INSERT Department ON
INSERT INTO	Department (Department_ID, Department_Name, Department_Description)
VALUES (1, 'Receptionist', 'Helps Customers With Booking + Check In and Out Of Hotel')
INSERT INTO	Department (Department_ID, Department_Name, Department_Description)
VALUES (2, 'Service', 'Helping Hotel Guests and Giving Them The Best Experience Possible During Their Visit.')
INSERT INTO	Department (Department_ID, Department_Name, Department_Description)
VALUES (3, 'Cleaning', 'Maintaining The Cleaness Of The Hotel For the Guests.')
SET IDENTITY_INSERT Department OFF

SET IDENTITY_INSERT Facilities ON
INSERT INTO Facilities (Facility_ID, Hotel_ID, Facility_Type, Field)
VALUES (1, 1, 'Fitness Facility', 'Gym + Swimming Pool + SPA')
INSERT INTO Facilities (Facility_ID, Hotel_ID, Facility_Type, Field)
VALUES (2, 1, 'Business Facility', 'Meeting Room + Conference Room + Working Area')
INSERT INTO Facilities (Facility_ID, Hotel_ID, Facility_Type, Field)
VALUES (3, 1, 'Shopping Facility', 'Designer Stores + Gift Shops + Essentials Store')
INSERT INTO Facilities (Facility_ID, Hotel_ID, Facility_Type, Field)
VALUES (4, 2, 'Fitness Facility', 'Gym + Swimming Pool + SPA')
INSERT INTO Facilities (Facility_ID, Hotel_ID, Facility_Type, Field)
VALUES (5, 2, 'Business Facility', 'Meeting Room + Conference Room + Working Area')
INSERT INTO Facilities (Facility_ID, Hotel_ID, Facility_Type, Field)
VALUES (6, 2, 'Shopping Facility', 'Designer Stores + Gift Shops + Essentials Store')
INSERT INTO Facilities (Facility_ID, Hotel_ID, Facility_Type, Field)
VALUES (7, 3, 'Fitness Facility', 'Gym + Swimming Pool + SPA')
INSERT INTO Facilities (Facility_ID, Hotel_ID, Facility_Type, Field)
VALUES (8, 3, 'Business Facility', 'Meeting Room + Conference Room + Working Area')
INSERT INTO Facilities (Facility_ID, Hotel_ID, Facility_Type, Field)
VALUES (9, 3, 'Shopping Facility', 'Designer Stores + Gift Shops + Essentials Store')
SET IDENTITY_INSERT Facilities OFF


SET IDENTITY_INSERT Employee ON
INSERT INTO Employee (Employee_ID, Employee_FName, Employee_LName, Employee_Email, Employee_PhoneNumber, Employee_Rating, Employee_HireDate, Department_ID, Hotel_ID, Facility_ID)
VALUES (1, 'Cherilyn', 'Efraim', 'E_C515@gmail.com', '654-468-5416', 4, '2020-10-10', 1, 1, 2)
INSERT INTO Employee (Employee_ID, Employee_FName, Employee_LName, Employee_Email, Employee_PhoneNumber, Employee_Rating, Employee_HireDate, Department_ID, Hotel_ID, Facility_ID)
VALUES (2, 'Ture', 'Amaranta', 'Amaranta_T@gmail.com', '484-864-1357', NULL, '2022-11-10', 1, 2, 1)
INSERT INTO Employee (Employee_ID, Employee_FName, Employee_LName, Employee_Email, Employee_PhoneNumber, Employee_Rating, Employee_HireDate, Department_ID, Hotel_ID, Facility_ID)
VALUES (3, 'Mariela', 'Uzziel', 'Mariela_Uzziel4@gmail.com', NULL, 2, '2021-07-31', 1, 3, 3)
INSERT INTO Employee (Employee_ID, Employee_FName, Employee_LName, Employee_Email, Employee_PhoneNumber, Employee_Rating, Employee_HireDate, Department_ID, Hotel_ID, Facility_ID)
VALUES (4, 'Nicklas', 'Ramiro', 'Ramiro_N78@gmail.com', '468-465-9874', 3, '2021-01-12', 2, 1, 1)
INSERT INTO Employee (Employee_ID, Employee_FName, Employee_LName, Employee_Email, Employee_PhoneNumber, Employee_Rating, Employee_HireDate, Department_ID, Hotel_ID, Facility_ID)
VALUES (5, 'Abby', 'Hale', 'Abby234Hale@gmail.com', NULL, NULL, '2022-09-15', 2, 2, 2)
INSERT INTO Employee (Employee_ID, Employee_FName, Employee_LName, Employee_Email, Employee_PhoneNumber, Employee_Rating, Employee_HireDate, Department_ID, Hotel_ID, Facility_ID)
VALUES (6, 'Alcibiades', 'Rose', 'Alcibiades_R@gmail.com', '456-789-1342', 5, '2019-03-09', 2, 2, 3)
INSERT INTO Employee (Employee_ID, Employee_FName, Employee_LName, Employee_Email, Employee_PhoneNumber, Employee_Rating, Employee_HireDate, Department_ID, Hotel_ID, Facility_ID)
VALUES (7, 'Sandhya', 'Isabella', 'S_I84@gmail.com', '761-349-7468', 4, '2021-10-25', 2, 3, 2)
INSERT INTO Employee (Employee_ID, Employee_FName, Employee_LName, Employee_Email, Employee_PhoneNumber, Employee_Rating, Employee_HireDate, Department_ID, Hotel_ID, Facility_ID)
VALUES (8, 'Tevin', 'Tasia', 'TevinTasia465@gmail.com', '649-873-8499', 3, '2021-12-26', 2, 2, 1)
INSERT INTO Employee (Employee_ID, Employee_FName, Employee_LName, Employee_Email, Employee_PhoneNumber, Employee_Rating, Employee_HireDate, Department_ID, Hotel_ID, Facility_ID)
VALUES (9, 'Sudhir', 'Stan', 'StanSudhir_SS84@gmail.com', '484-315-1681', 1, '2022-02-14', 3, 3, 3)
INSERT INTO Employee (Employee_ID, Employee_FName, Employee_LName, Employee_Email, Employee_PhoneNumber, Employee_Rating, Employee_HireDate, Department_ID, Hotel_ID, Facility_ID)
VALUES (10, 'Hidayat', 'Rafinha', 'HR_515@gmail.com', '468-135-7613', 5, '2016-05-10', 3, 3, 3)
SET IDENTITY_INSERT Employee OFF


SET IDENTITY_INSERT Hotel_Service ON
INSERT INTO Hotel_Service (Hotel_Service_ID, Service_Type, Service_Name, Employee_ID, Hotel_ID)
VALUES (1, 'Food', 'Breakfast + Restaurant + Drinks', 4, 1)
INSERT INTO Hotel_Service (Hotel_Service_ID, Service_Type, Service_Name, Employee_ID, Hotel_ID)
VALUES (2, 'Car Parking', 'Regular Parking + Valet Parking', 5, 2)
INSERT INTO Hotel_Service (Hotel_Service_ID, Service_Type, Service_Name, Employee_ID, Hotel_ID)
VALUES (3, 'Customer Service', 'Taxi Calling + Car Rental + Other Services', 7, 3)
INSERT INTO Hotel_Service (Hotel_Service_ID, Service_Type, Service_Name, Employee_ID, Hotel_ID)
VALUES (4, 'Hotel Gym', 'Gym + Swimming-Pool + Sauna', 8, 1)
INSERT INTO Hotel_Service (Hotel_Service_ID, Service_Type, Service_Name, Employee_ID, Hotel_ID)
VALUES (5, 'Room Service', 'Room Cleaning + Restocking of Necessities', 6, 2)
SET IDENTITY_INSERT Hotel_Service OFF


SET IDENTITY_INSERT Hotel_Chain ON
INSERT INTO Hotel_Chain (Chain_ID, Chain_Name, Chain_Website, Chain_ContactNumber)
VALUES (1, 'Marriott', 'www.marriothotels.ca', '468-631-6158') 
SET IDENTITY_INSERT Hotel_Chain OFF


SET IDENTITY_INSERT Suppliers ON
INSERT INTO Suppliers (Supplier_ID, Supplier_Name, Supplier_ContactNumber, Supplier_Email, Supplier_ProductType, Facility_ID, Hotel_ID, Chain_ID)
VALUES (1, 'Supply Depot', '164-646-1513', 'SupplyDepot@gmail.com', 'Cleaning Products', 1, 1, 1) 
INSERT INTO Suppliers (Supplier_ID, Supplier_Name, Supplier_ContactNumber, Supplier_Email, Supplier_ProductType, Facility_ID, Hotel_ID, Chain_ID)
VALUES (2, 'Worldwide Beverages', '564-156-1651', 'WorldWideBev@gmail.com', 'Beverages', 2, 1, 1) 
INSERT INTO Suppliers (Supplier_ID, Supplier_Name, Supplier_ContactNumber, Supplier_Email, Supplier_ProductType, Facility_ID, Hotel_ID, Chain_ID)
VALUES (3, 'Highland Supply', '789-123-4562', 'Supply_Highland@gmail.com', 'Shopping', 3, 1, 1) 
INSERT INTO Suppliers (Supplier_ID, Supplier_Name, Supplier_ContactNumber, Supplier_Email, Supplier_ProductType, Facility_ID, Hotel_ID, Chain_ID)
VALUES (4, 'Transcon Trading', '186-381-7946', 'TT_84@gmail.com', 'Shopping', 3, 2, 1) 
INSERT INTO Suppliers (Supplier_ID, Supplier_Name, Supplier_ContactNumber, Supplier_Email, Supplier_ProductType, Facility_ID, Hotel_ID, Chain_ID)
VALUES (5, 'Coastline Trading', '167-984-6516', 'CT_78@gmail.com', 'Cleaning Products', 1, 2, 1) 
INSERT INTO Suppliers (Supplier_ID, Supplier_Name, Supplier_ContactNumber, Supplier_Email, Supplier_ProductType, Facility_ID, Hotel_ID, Chain_ID)
VALUES (6, 'Pacific Bevere', '485-135-6413', 'PacificDrinks@gmail.com', 'Beverages', 2, 2, 1) 
INSERT INTO Suppliers (Supplier_ID, Supplier_Name, Supplier_ContactNumber, Supplier_Email, Supplier_ProductType, Facility_ID, Hotel_ID, Chain_ID)
VALUES (7, 'Bluewaves Supply', '984-165-1351', 'Blue_Supply84@gmail.com', 'Cleaning Products', 1, 3, 1) 
INSERT INTO Suppliers (Supplier_ID, Supplier_Name, Supplier_ContactNumber, Supplier_Email, Supplier_ProductType, Facility_ID, Hotel_ID, Chain_ID)
VALUES (8, 'Richbay Supply', '894-163-4984', 'Richbay78@gmail.com', 'Beverages', 2, 3, 1) 
INSERT INTO Suppliers (Supplier_ID, Supplier_Name, Supplier_ContactNumber, Supplier_Email, Supplier_ProductType, Facility_ID, Hotel_ID, Chain_ID)
VALUES (9, 'Inline Distributing', '684-984-3541', 'ID465@gmail.com', 'Shopping', 3, 3, 1) 
SET IDENTITY_INSERT Suppliers OFF

SET IDENTITY_INSERT Invoice ON
INSERT INTO Invoice (Invoice_ID, Invoice_Date, ProductCost, Supplier_ID, Hotel_ID)
VALUES (1, '2022-10-25', 1500, 1, 1)
INSERT INTO Invoice (Invoice_ID, Invoice_Date, ProductCost, Supplier_ID, Hotel_ID)
VALUES (2, '2022-03-25', 2564, 2, 1)
INSERT INTO Invoice (Invoice_ID, Invoice_Date, ProductCost, Supplier_ID, Hotel_ID)
VALUES (3, '2022-07-04', 1634, 3, 1)
INSERT INTO Invoice (Invoice_ID, Invoice_Date, ProductCost, Supplier_ID, Hotel_ID)
VALUES (4, '2022-09-16', 8494, 4, 2)
INSERT INTO Invoice (Invoice_ID, Invoice_Date, ProductCost, Supplier_ID, Hotel_ID)
VALUES (5, '2022-02-07', 4138, 5, 2)
INSERT INTO Invoice (Invoice_ID, Invoice_Date, ProductCost, Supplier_ID, Hotel_ID)
VALUES (6, '2022-04-23', 4684, 6, 2)
INSERT INTO Invoice (Invoice_ID, Invoice_Date, ProductCost, Supplier_ID, Hotel_ID)
VALUES (7, '2022-11-14', 8974, 7, 3)
INSERT INTO Invoice (Invoice_ID, Invoice_Date, ProductCost, Supplier_ID, Hotel_ID)
VALUES (8, '2022-12-09', 4168, 8, 3)
INSERT INTO Invoice (Invoice_ID, Invoice_Date, ProductCost, Supplier_ID, Hotel_ID)
VALUES (9, '2022-01-10', 5612, 9, 3)
SET IDENTITY_INSERT Invoice OFF


SET IDENTITY_INSERT Payment ON
INSERT INTO Payment (Payment_ID, Payment_Date, Payment_Type, Payment_Total, Room_ID, Customer_ID)
VALUES (1, '2022-12-25', 'Credit Card', 15320, 1, 1)
INSERT INTO Payment (Payment_ID, Payment_Date, Payment_Type, Payment_Total, Room_ID, Customer_ID)
VALUES (2, '2022-11-25', 'Credit Card', 1900, 2, 2)
INSERT INTO Payment (Payment_ID, Payment_Date, Payment_Type, Payment_Total, Room_ID, Customer_ID)
VALUES (3, '2022-10-25', 'Check', 10000, 3, 3)
INSERT INTO Payment (Payment_ID, Payment_Date, Payment_Type, Payment_Total, Room_ID, Customer_ID)
VALUES (4, '2022-12-28', 'Credit Card', 12156, 4, 4)
INSERT INTO Payment (Payment_ID, Payment_Date, Payment_Type, Payment_Total, Room_ID, Customer_ID)
VALUES (5, '2023-01-04', 'Cash', 25050, 5, 5)
INSERT INTO Payment (Payment_ID, Payment_Date, Payment_Type, Payment_Total, Room_ID, Customer_ID)
VALUES (6, '2022-04-30', 'Cash', 19498, 6, 6)
INSERT INTO Payment (Payment_ID, Payment_Date, Payment_Type, Payment_Total, Room_ID, Customer_ID)
VALUES (7, '2023-06-25', 'Check', 30516, 7, 7)
INSERT INTO Payment (Payment_ID, Payment_Date, Payment_Type, Payment_Total, Room_ID, Customer_ID)
VALUES (8, '2023-12-25', 'Credit Card', 14052, 8, 8)
INSERT INTO Payment (Payment_ID, Payment_Date, Payment_Type, Payment_Total, Room_ID, Customer_ID)
VALUES (9, '2022-07-25', 'Check', 50564, 9, 9)
INSERT INTO Payment (Payment_ID, Payment_Date, Payment_Type, Payment_Total, Room_ID, Customer_ID)
VALUES (10, '2022-09-25', 'Check', 98408, 10, 10)
INSERT INTO Payment (Payment_ID, Payment_Date, Payment_Type, Payment_Total, Room_ID, Customer_ID)
VALUES (11, '2022-12-28', 'Credit Card', 40505, 11, 11)
SET IDENTITY_INSERT Payment OFF


SET IDENTITY_INSERT Bill ON
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (1, 1, NULL)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (2, 2, NULL)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (3, 3, NULL)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (4, 4, NULL)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (5, 5, NULL)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (6, 6, NULL)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (7, 7, NULL)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (8, 8, NULL)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (9, 9, NULL)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (10, 10, NULL)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (11, 11, NULL)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (12, NULL, 1)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (13, NULL, 2)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (14, NULL, 3)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (15, NULL, 4)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (16, NULL, 5)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (17, NULL, 6)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (18, NULL, 7)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (19, NULL, 8)
INSERT INTO Bill (Bill_ID, Customer_ID, Supplier_ID)
VALUES (20, NULL, 9)
SET IDENTITY_INSERT Bill OFF


