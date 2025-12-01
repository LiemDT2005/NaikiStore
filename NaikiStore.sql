USE [master]
GO
/****** Object:  Database [NaikiStore]    Script Date: 11/15/2025 7:45:54 PM ******/
CREATE DATABASE [NaikiStore]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'NaikiStore', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\NaikiStore.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'NaikiStore_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\NaikiStore_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [NaikiStore] SET COMPATIBILITY_LEVEL = 150
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [NaikiStore].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [NaikiStore] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [NaikiStore] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [NaikiStore] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [NaikiStore] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [NaikiStore] SET ARITHABORT OFF 
GO
ALTER DATABASE [NaikiStore] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [NaikiStore] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [NaikiStore] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [NaikiStore] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [NaikiStore] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [NaikiStore] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [NaikiStore] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [NaikiStore] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [NaikiStore] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [NaikiStore] SET  ENABLE_BROKER 
GO
ALTER DATABASE [NaikiStore] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [NaikiStore] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [NaikiStore] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [NaikiStore] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [NaikiStore] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [NaikiStore] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [NaikiStore] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [NaikiStore] SET RECOVERY FULL 
GO
ALTER DATABASE [NaikiStore] SET  MULTI_USER 
GO
ALTER DATABASE [NaikiStore] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [NaikiStore] SET DB_CHAINING OFF 
GO
ALTER DATABASE [NaikiStore] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [NaikiStore] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [NaikiStore] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [NaikiStore] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
EXEC sys.sp_db_vardecimal_storage_format N'NaikiStore', N'ON'
GO
ALTER DATABASE [NaikiStore] SET QUERY_STORE = OFF
GO
USE [NaikiStore]
GO
/****** Object:  Table [dbo].[CartItem]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CartItem](
	[CartItemID] [int] IDENTITY(1,1) NOT NULL,
	[CustomerID] [varchar](50) NOT NULL,
	[ProductVariantID] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
	[CreatedAt] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[CartItemID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Category]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Category](
	[CategoryID] [int] IDENTITY(1,1) NOT NULL,
	[CategoryName] [nvarchar](50) NULL,
	[Description] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[CategoryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Customer]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Customer](
	[CustomerID] [varchar](50) NOT NULL,
	[CustomerName] [nvarchar](255) NOT NULL,
	[Email] [varchar](100) NULL,
	[Avatar] [varchar](255) NULL,
	[TokenExpiry] [datetime] NULL,
	[Password] [varchar](255) NOT NULL,
	[Phone] [varchar](15) NULL,
	[Gender] [varchar](20) NULL,
	[Address] [nvarchar](255) NULL,
	[Status] [varchar](10) NULL,
	[PasswordRecoveryToken] [varchar](255) NULL,
	[CreatedAt] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[CustomerID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Feedback]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Feedback](
	[FeedbackID] [int] IDENTITY(1,1) NOT NULL,
	[CustomerID] [varchar](50) NOT NULL,
	[ProductID] [int] NOT NULL,
	[Rating] [int] NULL,
	[Comment] [nvarchar](200) NULL,
	[CreatedAt] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[FeedbackID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Image]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Image](
	[ImageID] [int] IDENTITY(1,1) NOT NULL,
	[ProductID] [int] NOT NULL,
	[ImageURL] [varchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[ImageID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ImportProduct]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ImportProduct](
	[ImportID] [int] IDENTITY(1,1) NOT NULL,
	[StaffID] [varchar](50) NOT NULL,
	[Supplier] [nvarchar](255) NOT NULL,
	[TotalCost] [decimal](18, 2) NULL,
	[CreatedAt] [datetime] NULL,
	[Status] [varchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[ImportID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ImportProductDetail]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ImportProductDetail](
	[ImportDetailID] [int] IDENTITY(1,1) NOT NULL,
	[ImportID] [int] NULL,
	[ProductVariantID] [int] NULL,
	[Quantity] [int] NOT NULL,
	[ImportAt] [datetime] NULL,
	[TotalCost] [decimal](18, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[ImportDetailID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Order]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Order](
	[OrderID] [int] IDENTITY(1,1) NOT NULL,
	[StaffID] [varchar](50) NULL,
	[CustomerID] [varchar](50) NOT NULL,
	[VoucherID] [int] NULL,
	[Status] [varchar](20) NULL,
	[PaymentMethod] [varchar](50) NULL,
	[TotalPrice] [decimal](18, 2) NULL,
	[Address] [nvarchar](255) NOT NULL,
	[Phone] [varchar](15) NOT NULL,
	[CreatedAt] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[OrderDetail]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderDetail](
	[OrderDetailID] [int] IDENTITY(1,1) NOT NULL,
	[OrderID] [int] NOT NULL,
	[ProductVariantID] [int] NOT NULL,
	[Price] [decimal](10, 2) NULL,
	[Quantity] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderDetailID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Product]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Product](
	[ProductID] [int] IDENTITY(1,1) NOT NULL,
	[CategoryID] [int] NOT NULL,
	[ProductName] [nvarchar](100) NOT NULL,
	[Description] [nvarchar](255) NULL,
	[Price] [decimal](10, 2) NULL,
	[CreatedAt] [datetime] NULL,
	[UpdatedAt] [datetime] NULL,
	[IsActive] [bit] NOT NULL,
	[DiscountPercent] [decimal](10, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[ProductID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ProductVariant]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProductVariant](
	[ProductVariantID] [int] IDENTITY(1,1) NOT NULL,
	[ProductID] [int] NOT NULL,
	[Size] [varchar](10) NOT NULL,
	[Color] [varchar](30) NOT NULL,
	[Quantity] [int] NOT NULL,
	[ImageURL] [varchar](255) NULL,
	[IsActive] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ProductVariantID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Staff]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Staff](
	[StaffID] [varchar](50) NOT NULL,
	[StaffName] [nvarchar](255) NOT NULL,
	[Email] [varchar](100) NULL,
	[Avatar] [varchar](255) NULL,
	[TokenExpiry] [datetime] NULL,
	[Password] [varchar](255) NOT NULL,
	[Phone] [varchar](15) NULL,
	[Gender] [varchar](20) NULL,
	[Address] [nvarchar](255) NULL,
	[Role] [varchar](10) NOT NULL,
	[Status] [varchar](10) NULL,
	[PasswordRecoveryToken] [varchar](255) NULL,
	[CitizenID] [varchar](20) NOT NULL,
	[HireDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[StaffID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Voucher]    Script Date: 11/15/2025 7:45:54 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Voucher](
	[VoucherID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](255) NULL,
	[Description] [nvarchar](255) NULL,
	[DiscountPercentage] [decimal](10, 2) NOT NULL,
	[MaxReducing] [decimal](10, 2) NOT NULL,
	[Code] [varchar](50) NOT NULL,
	[Quantity] [int] NULL,
	[ExpiryDate] [datetime] NULL,
	[IsActive] [bit] NULL,
	[MinOrderValue] [decimal](10, 2) NOT NULL,
	[MaxUsagePerUser] [int] NOT NULL,
	[UsageCount] [int] NOT NULL,
	[StartDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[VoucherID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[CartItem] ON 
GO
INSERT [dbo].[CartItem] ([CartItemID], [CustomerID], [ProductVariantID], [Quantity], [CreatedAt]) VALUES (1, N'C011', 114, 1, CAST(N'2025-11-01T08:51:04.780' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[CartItem] OFF
GO
SET IDENTITY_INSERT [dbo].[Category] ON 
GO
INSERT [dbo].[Category] ([CategoryID], [CategoryName], [Description]) VALUES (1, N'Shoe', N'Various types of sports and lifestyle shoes')
GO
INSERT [dbo].[Category] ([CategoryID], [CategoryName], [Description]) VALUES (2, N'T-Shirt', N'Casual and sports T-shirts')
GO
INSERT [dbo].[Category] ([CategoryID], [CategoryName], [Description]) VALUES (3, N'Trousers', N'Training and lifestyle trousers')
GO
INSERT [dbo].[Category] ([CategoryID], [CategoryName], [Description]) VALUES (4, N'Accessories', N'Fashion and sports accessories')
GO
INSERT [dbo].[Category] ([CategoryID], [CategoryName], [Description]) VALUES (5, N'Bag', N'Sports and lifestyle bags')
GO
SET IDENTITY_INSERT [dbo].[Category] OFF
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C001', N'Nguyen Van A', N'vana@example.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0901111111', N'Male', N'Hanoi, Vietnam', N'BANNED', NULL, CAST(N'2025-10-06T10:09:35.137' AS DateTime))
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C0010', N'Dang Thi J', N'thij@example.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0901111120', N'Female', N'Quang Ninh, Vietnam', N'BANNED', NULL, CAST(N'2025-10-06T10:09:35.137' AS DateTime))
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C0011', N'Liem', N'liemdt.ce190697@gmail.com', NULL, CAST(N'2025-11-11T17:19:42.000' AS DateTime), N'$2a$12$eKz8VbG7PJRuy9kC9S5Kqebji16AUiRy3yk8kSAfzc9wVDxHODqb6', N'0772017905', N'Male', N'Cần thơ', N'Active', N'160750', CAST(N'2025-01-11T00:00:00.000' AS DateTime))
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C002', N'Tran Thi B', N'thib@example.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0901111112', N'Female', N'Ho Chi Minh City, Vietnam', N'Active', NULL, CAST(N'2025-10-06T10:09:35.137' AS DateTime))
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C003', N'Le Van C', N'vanc@example.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0901111113', N'Male', N'Da Nang, Vietnam', N'Active', NULL, CAST(N'2025-10-06T10:09:35.137' AS DateTime))
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C004', N'Pham Thi D', N'thid@example.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0901111114', N'Female', N'Hai Phong, Vietnam', N'Active', NULL, CAST(N'2025-10-06T10:09:35.137' AS DateTime))
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C005', N'Hoang Van E', N'vane@example.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0901111115', N'Male', N'Can Tho, Vietnam', N'Active', NULL, CAST(N'2025-10-06T10:09:35.137' AS DateTime))
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C006', N'Do Thi F', N'thif@example.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0901111116', N'Female', N'Hue, Vietnam', N'Active', NULL, CAST(N'2025-10-06T10:09:35.137' AS DateTime))
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C007', N'Bui Van G', N'vang@example.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0901111117', N'Male', N'Nha Trang, Vietnam', N'Active', NULL, CAST(N'2025-10-06T10:09:35.137' AS DateTime))
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C008', N'Ngo Thi H', N'thih@example.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0901111118', N'Female', N'Vung Tau, Vietnam', N'Active', NULL, CAST(N'2025-10-06T10:09:35.137' AS DateTime))
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C009', N'Vu Van I', N'vani@example.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0901111119', N'Male', N'Da Lat, Vietnam', N'Active', NULL, CAST(N'2025-10-06T10:09:35.137' AS DateTime))
GO
INSERT [dbo].[Customer] ([CustomerID], [CustomerName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Status], [PasswordRecoveryToken], [CreatedAt]) VALUES (N'C011', N'Khoa', N'khoa@example.com', N'login/defaultAvatar.png', NULL, N'$2a$12$eKz8VbG7PJRuy9kC9S5Kqebji16AUiRy3yk8kSAfzc9wVDxHODqb6', N'0900000999', N'MALE', N'CT', N'ACTIVE', NULL, CAST(N'2025-11-01T08:50:22.850' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Feedback] ON 
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (3, N'C002', 2, 4, N'Classic look, feels comfortable for daily wear.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (4, N'C003', 3, 5, N'My favorite Jordan ever — perfect fit and quality.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (5, N'C004', 4, 4, N'Good running feel, cushioning could be better.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (6, N'C005', 5, 5, N'Nice material and simple Naiki design.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (7, N'C001', 6, 4, N'Comfortable for workout sessions, fits perfectly.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (8, N'C002', 7, 5, N'Love the Jordan vibe! Stylish and comfy.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (9, N'C003', 8, 5, N'Unique Barcelona edition — must have for fans!', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (10, N'C004', 9, 3, N'Quality is fine but expected a tighter fit.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (11, N'C005', 10, 5, N'Love the casual style and soft fabric.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (12, N'C001', 11, 4, N'Perfect joggers for gym workouts.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (13, N'C002', 12, 5, N'Excellent fleece quality, warm and soft!', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (14, N'C003', 13, 4, N'Nice cap, fits snugly and feels premium.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (15, N'C004', 14, 5, N'Stylish bucket hat, very good quality.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (16, N'C005', 15, 4, N'Soft socks, perfect for everyday training.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (17, N'C001', 16, 5, N'Jordan socks are the best! Very comfy.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (18, N'C002', 17, 5, N'Spacious and durable — ideal for daily use.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (19, N'C003', 18, 4, N'Lightweight bag, good for travel.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (20, N'C004', 19, 5, N'Compact and stylish cross-body bag.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (21, N'C005', 20, 5, N'Love this waistpack! Great quality and comfort.', CAST(N'2025-10-06T10:15:05.400' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (22, N'C011', 1, 5, N'Good', CAST(N'2025-11-01T22:19:50.013' AS DateTime))
GO
INSERT [dbo].[Feedback] ([FeedbackID], [CustomerID], [ProductID], [Rating], [Comment], [CreatedAt]) VALUES (23, N'C0011', 4, 1, N'aaaaaa', CAST(N'2025-11-15T12:47:38.207' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Feedback] OFF
GO
SET IDENTITY_INSERT [dbo].[Image] ON 
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (1, 1, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/5086cd44-a94b-4495-989d-1e853ed9262b/NIKE+GATO.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (2, 1, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b24a5bb7-a617-4376-94dc-f9fae44f4513/NIKE+GATO.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (3, 1, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4742a5d4-77ed-4d40-be27-1164d01dbb5b/NIKE+GATO.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (4, 1, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/acb65efc-f1a5-4b98-a537-f27ec7d6350c/NIKE+GATO.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (5, 1, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/48c8e451-e9b9-4c9d-917f-9960a720710a/NIKE+GATO.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (6, 2, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/13cd1870-3b48-4615-aac1-f90f1c7af698/NIKE+DUNK+LOW+RETRO.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (7, 2, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/ede58b81-e104-485c-9bd3-0e550c089865/NIKE+DUNK+LOW+RETRO.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (8, 2, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/554a9978-f666-463c-b880-c8d9859d314b/NIKE+DUNK+LOW+RETRO.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (9, 2, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/940edba1-de99-4546-b44e-f80d4c3507d0/NIKE+DUNK+LOW+RETRO.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (10, 2, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/340ce868-001b-40bd-a6ec-5cbd956f92a7/NIKE+DUNK+LOW+RETRO.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (11, 3, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/1047815c-76e8-435c-b847-aeff3464497a/JORDAN+MVP+92.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (12, 3, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/7722ddc2-e43b-42c5-b889-3ef700fb621b/JORDAN+MVP+92.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (13, 3, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/c37addcd-abf0-47b9-ae97-56251e6dae74/JORDAN+MVP+92.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (14, 3, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/35fe070d-71fd-4ce2-8244-cd1a165f5619/JORDAN+MVP+92.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (15, 3, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/4053a4be-6d0f-479d-9175-cba1a62bcd95/JORDAN+MVP+92.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (16, 4, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a9491a50-b801-4769-b953-c82615754396/W+NIKE+VOMERO+18.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (17, 4, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b4cf9d71-ed13-4a43-997b-a67b25869795/W+NIKE+VOMERO+18.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (18, 4, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/cef7ea89-17bc-4efe-83c2-7ef5ae556723/W+NIKE+VOMERO+18.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (19, 4, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4ada00eb-3df8-4e9f-a97e-07004e837b9a/W+NIKE+VOMERO+18.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (20, 4, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/18eef397-ce74-4fa2-83bf-c8e77b795036/W+NIKE+VOMERO+18.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (21, 5, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/835c0849-7dae-4268-99a0-1ad606e8970f/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (22, 5, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/e00729a5-1aa4-4125-aa2e-605d748dde13/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (23, 5, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/025fcce7-dec4-455d-b089-4a45c4aed01d/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (24, 5, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/19f2a6e1-2c17-445a-b021-d88a2ebb734d/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (25, 5, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/c6b6b79d-3f22-4132-a823-80b6081564b0/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (26, 6, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/d3587d36-5c4f-4533-aaaf-52f33301bd8d/AS+M+NK+DF+TEE+HBR+NOVELTY.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (27, 6, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/d233d135-a092-48c1-99d3-b0cd92a870a5/AS+M+NK+DF+TEE+HBR+NOVELTY.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (28, 6, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/0400eb40-b640-4a13-b1c2-6b15871bb7b1/AS+M+NK+DF+TEE+HBR+NOVELTY.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (29, 6, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/c7b99f3a-8aa4-48d2-9b64-85da70caefb0/AS+M+NK+DF+TEE+HBR+NOVELTY.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (30, 6, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/aa14fc32-3d0f-4a2a-acd8-6f7b15134e88/AS+M+NK+DF+TEE+HBR+NOVELTY.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (31, 7, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ea2dad46-ba26-486d-99e7-9685ee36d946/M+J+BRK+RLT+JM+SS+CREW.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (32, 7, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/5f337631-ea5a-4b48-b686-302d331fc0f5/M+J+BRK+RLT+JM+SS+CREW.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (33, 7, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ba013e55-8f35-43b2-b1a3-7e46cb0b560d/M+J+BRK+RLT+JM+SS+CREW.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (34, 7, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/3f0e2710-5249-451f-b86b-d60978f1c22a/M+J+BRK+RLT+JM+SS+CREW.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (35, 7, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/bd23f46b-ddd8-4e0e-8b66-b3640de6d0ae/M+J+BRK+RLT+JM+SS+CREW.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (36, 8, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/fc7059f3-6f2d-4c38-a39f-1c5c1e876e74/FCB+M+NK+T90+REMIX+TEE.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (37, 8, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/eeae5e04-7241-4ba7-be86-4d65ba21b428/FCB+M+NK+T90+REMIX+TEE.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (38, 8, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/cc90f828-c696-42e5-8294-9f5d790f022c/FCB+M+NK+T90+REMIX+TEE.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (39, 8, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4d72cee8-1d54-4776-adaf-659ab6003e07/FCB+M+NK+T90+REMIX+TEE.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (40, 8, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/bc7855da-3070-458a-82ce-0aa6231d4396/FCB+M+NK+T90+REMIX+TEE.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (41, 9, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4637ae5b-1298-4453-aa58-322d8d2958d9/AS+M+NP+DF+3QT+TIGHT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (42, 9, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/9b2bddad-171c-4082-b751-14b9c7ced171/AS+M+NP+DF+3QT+TIGHT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (43, 9, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/7e770604-dd03-401b-99b6-c8a7054b6648/AS+M+NP+DF+3QT+TIGHT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (44, 9, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/8073eae8-215f-446e-9147-45596fef6945/AS+M+NP+DF+3QT+TIGHT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (45, 9, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/c34ead85-7334-4f5f-ab3c-9df3daa168b5/AS+M+NP+DF+3QT+TIGHT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (46, 10, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/37def7c3-f0f3-47d9-8413-7dd605decee4/M+J+BRK+WVN+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (47, 10, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/4813c108-ffcd-4e4f-b50d-f6359cfca4d6/M+J+BRK+WVN+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (48, 10, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/e44a87bf-d0ca-4148-820c-8f21506bcf30/M+J+BRK+WVN+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (49, 10, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/a9014a79-ddad-4507-a7c1-11d77984449c/M+J+BRK+WVN+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (50, 10, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/6e3d76e5-2e88-4017-b1db-70c74376cf80/M+J+BRK+WVN+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (51, 11, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/cb8d04ff-690b-42ca-aa25-dab2dd2ff260/AS+M+NK+DF+TCH+WVN+OH+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (52, 11, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/245798be-bb34-4bd3-b2b4-912e55583ffa/AS+M+NK+DF+TCH+WVN+OH+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (53, 11, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/d9704d84-ded6-42fa-bd0b-99b9fc5c3bea/AS+M+NK+DF+TCH+WVN+OH+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (54, 11, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/92f073a6-9f32-4aa3-a323-699c9fecd4be/AS+M+NK+DF+TCH+WVN+OH+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (55, 11, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b988520d-70b9-46b5-a444-c8ac3b4e042f/AS+M+NK+DF+TCH+WVN+OH+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (56, 12, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/4e64459b-ad41-4079-9155-df9477b358d7/M+J+FLT+FLC+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (57, 12, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/154e52f3-ac5d-4f8f-a6b5-7506d1583161/M+J+FLT+FLC+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (58, 12, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/bf31d6c1-5e29-49f3-9d5f-db90a7165511/M+J+FLT+FLC+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (59, 12, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/670c4e85-e7e7-4b37-9458-6d6ac92c74a3/M+J+FLT+FLC+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (60, 12, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/20cb73c3-f945-4890-8676-c4a3a2c7d2f1/M+J+FLT+FLC+PANT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (61, 13, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ea17ccb2-7bad-4ab0-80a8-db89e1935cc6/U+J+PRO+CAP+S+FB+JUMPMAN.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (62, 13, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/3521b7f0-2349-4ebe-a633-a64f2404988c/U+J+PRO+CAP+S+FB+JUMPMAN.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (63, 13, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/bf619dfc-af3d-485d-8dc8-441efce919e8/U+J+PRO+CAP+S+FB+JUMPMAN.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (64, 13, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/740cb20e-3847-472c-8b4f-09ab40dc08a7/U+J+PRO+CAP+S+FB+JUMPMAN.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (65, 13, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/42715010-025c-4076-b36b-862e6f9cc784/U+J+PRO+CAP+S+FB+JUMPMAN.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (66, 14, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/bdc6c613-5d80-465c-b639-eb9c937a5ae8/U+NK+DF+APEX+BKT+SB+NEW+P.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (67, 14, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/ce323d75-fe43-4bc1-97c1-e0fbf029582e/U+NK+DF+APEX+BKT+SB+NEW+P.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (68, 14, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/8cc3c0f5-7978-4539-84b6-1c597fb46865/U+NK+DF+APEX+BKT+SB+NEW+P.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (69, 14, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/59449dd8-9d33-4074-aab6-4319d8808eb8/U+NK+DF+APEX+BKT+SB+NEW+P.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (70, 15, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/65114358-e30e-437e-b20b-27dd1987ace4/U+NK+ED+CRW+1P-144+UPTMPO+PTCH.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (71, 15, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/e45b481a-ff0e-4229-8dbd-37650d081593/U+NK+ED+CRW+1P-144+UPTMPO+PTCH.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (72, 15, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/2038a1e4-5660-4372-8726-2d0a83f6f3dd/U+NK+ED+CRW+1P-144+UPTMPO+PTCH.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (73, 15, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/1c9c7356-f950-4cd7-b0cd-dd1bdf6095b6/U+NK+ED+CRW+1P-144+UPTMPO+PTCH.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (74, 16, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/67746fd4-7cd3-4e3a-844e-ca600c9b8afe/U+J+ED+PLY+CRW+1PR+-+144+FLT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (75, 16, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ba52091b-d576-49a3-80cc-a1f15f69c2dc/U+J+ED+PLY+CRW+1PR+-+144+FLT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (76, 16, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/5cc18618-3418-4692-8422-6c3b25f57eff/U+J+ED+PLY+CRW+1PR+-+144+FLT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (77, 16, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/9053bd0e-6afb-46b7-96e4-39e7bbb8f6da/U+J+ED+PLY+CRW+1PR+-+144+FLT.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (78, 17, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/842d9279-5e5b-4160-b985-d220f60de229/NK+HAYWARD+FUTURA+BKPK+-+SOLID.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (79, 17, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/e3e177ea-e6b9-4ffb-8a2e-e825c2303436/NK+HAYWARD+FUTURA+BKPK+-+SOLID.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (80, 17, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/de0342c5-06a6-4ba9-a463-ad9ec4d8ed47/NK+HAYWARD+FUTURA+BKPK+-+SOLID.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (81, 17, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/9ee1b1a0-092e-432a-8a0c-a28f6ab0f6f5/NK+HAYWARD+FUTURA+BKPK+-+SOLID.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (82, 17, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/0c5e865d-b31c-46df-b10f-95525a4da331/NK+HAYWARD+FUTURA+BKPK+-+SOLID.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (83, 18, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/f65e99b8-7c45-49a4-a0e6-1598a0013b0c/W+NSW+FUTURA365+MINI+BPK-SWIRL.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (84, 18, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/50ec97b3-211f-431d-949b-574871aa6885/W+NSW+FUTURA365+MINI+BPK-SWIRL.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (85, 18, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/cd466ae9-dee1-40b5-9ded-ab089bababaa/W+NSW+FUTURA365+MINI+BPK-SWIRL.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (86, 18, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/c002bdb7-6293-4bd9-abe5-d8a3f8c618c9/W+NSW+FUTURA365+MINI+BPK-SWIRL.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (87, 18, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/6fbf9927-5a39-46ef-b525-fb518a164748/W+NSW+FUTURA365+MINI+BPK-SWIRL.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (88, 19, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/0672b208-0685-4f3d-aeca-e851cd13b503/NK+NSW+ESSENTIALS+CROSSBODY.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (89, 19, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/9a307554-f387-4378-88f0-b5423b248454/NK+NSW+ESSENTIALS+CROSSBODY.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (90, 19, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/416fe1d3-6f01-480f-9a45-3fd2d5c1de07/NK+NSW+ESSENTIALS+CROSSBODY.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (91, 19, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/3424d822-eaba-4cd7-b287-cd53f5a45788/NK+NSW+ESSENTIALS+CROSSBODY.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (92, 19, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4c573a2a-ff98-48ab-bcef-7ce6da613e42/NK+NSW+ESSENTIALS+CROSSBODY.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (93, 20, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/f5a54569-076a-403e-b3ca-bc8567fce677/NK+HERITAGE+S+WAISTPACK.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (94, 20, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/858351f8-f2f2-4d38-baa9-a360f6ce5031/NK+HERITAGE+S+WAISTPACK.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (95, 20, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/842ae53a-93b2-41ff-b184-49067b0af229/NK+HERITAGE+S+WAISTPACK.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (96, 20, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/aca5ba18-08ba-444c-a257-6d86fecf5103/NK+HERITAGE+S+WAISTPACK.png')
GO
INSERT [dbo].[Image] ([ImageID], [ProductID], [ImageURL]) VALUES (97, 20, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/5a633d78-923d-4129-a202-b5186a74ef77/NK+HERITAGE+S+WAISTPACK.png')
GO
SET IDENTITY_INSERT [dbo].[Image] OFF
GO
SET IDENTITY_INSERT [dbo].[ImportProduct] ON 
GO
INSERT [dbo].[ImportProduct] ([ImportID], [StaffID], [Supplier], [TotalCost], [CreatedAt], [Status]) VALUES (1, N'S006', N'Cty TNHH', CAST(11556134.00 AS Decimal(18, 2)), CAST(N'2025-11-15T11:59:02.210' AS DateTime), N'completed')
GO
INSERT [dbo].[ImportProduct] ([ImportID], [StaffID], [Supplier], [TotalCost], [CreatedAt], [Status]) VALUES (2, N'S006', N'Cty TNHH', CAST(115450208.00 AS Decimal(18, 2)), CAST(N'2025-11-15T12:22:22.770' AS DateTime), N'completed')
GO
SET IDENTITY_INSERT [dbo].[ImportProduct] OFF
GO
SET IDENTITY_INSERT [dbo].[ImportProductDetail] ON 
GO
INSERT [dbo].[ImportProductDetail] ([ImportDetailID], [ImportID], [ProductVariantID], [Quantity], [ImportAt], [TotalCost]) VALUES (1, 1, 9, 111, CAST(N'2025-11-15T11:59:02.253' AS DateTime), CAST(359528992.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[ImportProductDetail] ([ImportDetailID], [ImportID], [ProductVariantID], [Quantity], [ImportAt], [TotalCost]) VALUES (2, 1, 9, 11, CAST(N'2025-11-15T11:59:02.257' AS DateTime), CAST(35629000.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[ImportProductDetail] ([ImportDetailID], [ImportID], [ProductVariantID], [Quantity], [ImportAt], [TotalCost]) VALUES (3, 1, 19, 11, CAST(N'2025-11-15T11:59:02.260' AS DateTime), CAST(46849000.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[ImportProductDetail] ([ImportDetailID], [ImportID], [ProductVariantID], [Quantity], [ImportAt], [TotalCost]) VALUES (4, 1, 64, 1, CAST(N'2025-11-15T11:59:02.260' AS DateTime), CAST(819000.00 AS Decimal(18, 2)))
GO
INSERT [dbo].[ImportProductDetail] ([ImportDetailID], [ImportID], [ProductVariantID], [Quantity], [ImportAt], [TotalCost]) VALUES (5, 2, 6, 112211212, CAST(N'2025-11-15T12:22:22.793' AS DateTime), CAST(363452145074176.00 AS Decimal(18, 2)))
GO
SET IDENTITY_INSERT [dbo].[ImportProductDetail] OFF
GO
SET IDENTITY_INSERT [dbo].[Order] ON 
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (3, N'S002', N'C001', NULL, N'completed', N'cash', CAST(53270000.00 AS Decimal(18, 2)), N'Can Tho', N'0900000123', CAST(N'2025-10-11T20:55:45.400' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (4, N'S002', N'C011', NULL, N'completed', N'cash', CAST(1000000.00 AS Decimal(18, 2)), N'Can Tho', N'', CAST(N'2025-11-01T08:52:57.000' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (7, N'S006', N'C0011', NULL, N'completed', N'cash', CAST(3239000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-08T23:00:43.487' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (8, N'S003', N'C0011', NULL, N'completed', N'cash', CAST(6168000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-09T08:59:35.580' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (9, N'S004', N'C0011', NULL, N'completed', N'cash', CAST(819000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-10T12:56:27.913' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (10, N'S005', N'C0011', NULL, N'completed', N'cash', CAST(3239000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-10T22:01:06.070' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (11, N'S002', N'C0011', NULL, N'completed', N'cash', CAST(4106000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-10T22:03:06.763' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (12, N'S006', N'C0011', NULL, N'completed', N'cash', CAST(4259000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-10T22:13:49.300' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (13, N'S006', N'C0011', NULL, N'completed', N'cash', CAST(1529000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-10T22:16:11.220' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (14, N'S006', N'C0011', NULL, N'completed', N'cash', CAST(819000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-10T22:17:08.820' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (15, NULL, N'C0011', NULL, N'completed', N'cash', CAST(12476000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-12T07:57:18.920' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (16, NULL, N'C0011', NULL, N'cancelled', N'cash', CAST(2929000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-12T08:05:40.863' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (17, NULL, N'C0011', NULL, N'cancelled', N'cash', CAST(27846000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-12T08:33:31.457' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (18, NULL, N'C0011', NULL, N'cancelled', N'cash', CAST(3239000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-12T08:47:09.337' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (19, NULL, N'C0011', NULL, N'cancelled', N'cash', CAST(2038000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-12T13:04:36.307' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (20, N'S006', N'C0011', NULL, N'cancelled', N'cash', CAST(4259000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-13T20:30:15.260' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (21, NULL, N'C0011', NULL, N'cancelled', N'cash', CAST(2591200.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-13T21:02:44.733' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (22, NULL, N'C0011', NULL, N'cancelled', N'cash', CAST(7773600.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-13T21:53:29.583' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (23, NULL, N'C0011', NULL, N'pending', N'bank transfer', CAST(16614300.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-14T10:19:49.040' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (24, NULL, N'C0011', NULL, N'cancelled', N'cash', CAST(819000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-14T10:40:11.837' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (25, NULL, N'C0011', NULL, N'pending', N'bank transfer', CAST(3407200.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-14T12:57:32.290' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (26, NULL, N'C0011', NULL, N'failed', N'bank transfer', CAST(229500.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-14T12:58:59.540' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (27, N'S006', N'C0011', NULL, N'completed', N'bank transfer', CAST(3407200.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-14T13:51:50.077' AS DateTime))
GO
INSERT [dbo].[Order] ([OrderID], [StaffID], [CustomerID], [VoucherID], [Status], [PaymentMethod], [TotalPrice], [Address], [Phone], [CreatedAt]) VALUES (28, NULL, N'C0011', NULL, N'cancelled', N'cash', CAST(1989000.00 AS Decimal(18, 2)), N'Cần thơ', N'0772017905', CAST(N'2025-11-14T13:55:49.163' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Order] OFF
GO
SET IDENTITY_INSERT [dbo].[OrderDetail] ON 
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (1, 3, 1, CAST(3239000.00 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (2, 3, 5, CAST(3239000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (3, 3, 12, CAST(2929000.00 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (4, 3, 17, CAST(4259000.00 AS Decimal(10, 2)), 3)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (5, 3, 42, CAST(819000.00 AS Decimal(10, 2)), 4)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (6, 3, 50, CAST(819000.00 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (7, 3, 70, CAST(819000.00 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (8, 3, 80, CAST(819000.00 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (9, 3, 90, CAST(1739000.00 AS Decimal(10, 2)), 3)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (10, 3, 100, CAST(2859000.00 AS Decimal(10, 2)), 3)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (11, 3, 112, CAST(769000.00 AS Decimal(10, 2)), 3)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (12, 3, 120, CAST(459000.00 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (14, 3, 125, CAST(1069000.00 AS Decimal(10, 2)), 4)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (15, 4, 1, CAST(3239000.00 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (16, 4, 5, CAST(3239000.00 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (19, 7, 3, CAST(3239000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (20, 8, 11, CAST(2929000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (21, 8, 6, CAST(3239000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (22, 9, 47, CAST(819000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (23, 10, 6, CAST(3239000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (24, 11, 108, CAST(709000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (25, 11, 73, CAST(1019000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (26, 11, 127, CAST(639000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (27, 11, 82, CAST(1739000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (28, 12, 39, CAST(4259000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (29, 13, 123, CAST(1529000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (30, 14, 48, CAST(819000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (31, 15, 6, CAST(3239000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (32, 15, 7, CAST(3239000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (33, 15, 21, CAST(4259000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (34, 15, 83, CAST(1739000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (35, 16, 11, CAST(2929000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (36, 17, 48, CAST(819000.00 AS Decimal(10, 2)), 34)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (37, 18, 6, CAST(3239000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (38, 19, 73, CAST(1019000.00 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (39, 20, 26, CAST(4259000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (40, 21, 6, CAST(2591200.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (41, 22, 4, CAST(2591200.00 AS Decimal(10, 2)), 3)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (42, 23, 83, CAST(1739000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (43, 23, 26, CAST(4259000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (44, 23, 36, CAST(4259000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (45, 23, 1, CAST(3239000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (46, 23, 3, CAST(3239000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (47, 23, 126, CAST(819000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (48, 23, 11, CAST(2929000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (49, 24, 60, CAST(819000.00 AS Decimal(10, 2)), 2)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (50, 25, 26, CAST(4259000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (51, 26, 115, CAST(459000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (52, 27, 26, CAST(4259000.00 AS Decimal(10, 2)), 1)
GO
INSERT [dbo].[OrderDetail] ([OrderDetailID], [OrderID], [ProductVariantID], [Price], [Quantity]) VALUES (53, 28, 103, CAST(1989000.00 AS Decimal(10, 2)), 1)
GO
SET IDENTITY_INSERT [dbo].[OrderDetail] OFF
GO
SET IDENTITY_INSERT [dbo].[Product] ON 
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (1, 1, N'Naiki Gato', N'Lightweight power for every futsal game', CAST(3239000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(20.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (2, 1, N'Naiki Dunk Low Retro', N'Old-school vibes, new-age comfort', CAST(2929000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (3, 1, N'Air Jordan MVP 92', N'Power, heritage, and style', CAST(4259000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(40.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (4, 1, N'Naki Vomero 18', N'Smooth, responsive, unstoppable', CAST(4259000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(20.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (5, 2, N'Running T-Shirt', N'Cotton T-shirt with Naiki logo', CAST(819000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (6, 2, N'Fitness T-Shirt', N'Stay cool, stay strong', CAST(819000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(50.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (7, 2, N'Jordan Brooklyn', N'Classic Jordan vibes for everyday comfort', CAST(819000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (8, 2, N'F.C.Barcelona', N'Exclusive limited edition T-Shirt', CAST(1019000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(20.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (9, 3, N'Naiki Pro', N'Athletic slim fit track pants', CAST(819000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (10, 3, N'Jordan Essentials', N'Everyday casual trousers', CAST(1739000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(50.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (11, 3, N'Naiki Tech', N'Comfortable joggers for workouts', CAST(2859000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(40.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (12, 3, N'Jordan Flight Fleece', N'Everyday comfort with Jordan’s legendary touch.', CAST(1989000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (13, 4, N'Jordan Jumpman Pro', N'Adjustable sports cap', CAST(709000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (14, 4, N'Naiki Apex Bucket Hat', N'Stay shaded, stay stylish — the perfect hat', CAST(769000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(40.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (15, 4, N'Crew Sock Plus Cushioned (1 Pair)', N'Breathable cotton sports socks', CAST(459000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(50.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (16, 4, N'Crew Sock Jordan Everyday (1 Pair)', N'Breathable cotton sports socks', CAST(459000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (17, 5, N'Naiki Hayward', N'Your go-to bag for work, travel, and play', CAST(1529000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (18, 5, N'Naiki Sportwear Futura 365', N'Lightweight, durable, and ready for any journey', CAST(1069000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (19, 5, N'Cross-Body Bag Essentials', N'Carry your essentials in style — the perfect bag', CAST(819000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(0.00 AS Decimal(10, 2)))
GO
INSERT [dbo].[Product] ([ProductID], [CategoryID], [ProductName], [Description], [Price], [CreatedAt], [UpdatedAt], [IsActive], [DiscountPercent]) VALUES (20, 5, N'Heritage Waistpack', N'Smart design. Everyday comfort. Timeless style', CAST(639000.00 AS Decimal(10, 2)), CAST(N'2025-10-06T10:10:11.637' AS DateTime), CAST(N'2025-10-06T10:10:11.637' AS DateTime), 1, CAST(0.00 AS Decimal(10, 2)))
GO
SET IDENTITY_INSERT [dbo].[Product] OFF
GO
SET IDENTITY_INSERT [dbo].[ProductVariant] ON 
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (1, 1, N'39', N'Yellow', 29, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/9a2f6dfb-2476-4438-b8df-5e628bf2ae19/NIKE+GATO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (2, 1, N'40', N'Yellow', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/9a2f6dfb-2476-4438-b8df-5e628bf2ae19/NIKE+GATO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (3, 1, N'41', N'Yellow', 29, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/9a2f6dfb-2476-4438-b8df-5e628bf2ae19/NIKE+GATO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (4, 1, N'42', N'Yellow', 39, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/9a2f6dfb-2476-4438-b8df-5e628bf2ae19/NIKE+GATO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (5, 1, N'43', N'Yellow', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/9a2f6dfb-2476-4438-b8df-5e628bf2ae19/NIKE+GATO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (6, 1, N'39', N'Blue', 112211237, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/acb65efc-f1a5-4b98-a537-f27ec7d6350c/NIKE+GATO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (7, 1, N'40', N'Blue', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/acb65efc-f1a5-4b98-a537-f27ec7d6350c/NIKE+GATO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (8, 1, N'41', N'Blue', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/acb65efc-f1a5-4b98-a537-f27ec7d6350c/NIKE+GATO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (9, 1, N'42', N'Blue', 152, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/acb65efc-f1a5-4b98-a537-f27ec7d6350c/NIKE+GATO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (10, 1, N'43', N'Blue', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/acb65efc-f1a5-4b98-a537-f27ec7d6350c/NIKE+GATO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (11, 2, N'39', N'Black', 23, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/13cd1870-3b48-4615-aac1-f90f1c7af698/NIKE+DUNK+LOW+RETRO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (12, 2, N'40', N'Black', 25, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/13cd1870-3b48-4615-aac1-f90f1c7af698/NIKE+DUNK+LOW+RETRO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (13, 2, N'42', N'Black', 25, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/13cd1870-3b48-4615-aac1-f90f1c7af698/NIKE+DUNK+LOW+RETRO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (14, 2, N'43', N'Black', 25, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/13cd1870-3b48-4615-aac1-f90f1c7af698/NIKE+DUNK+LOW+RETRO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (15, 2, N'44', N'Black', 25, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/13cd1870-3b48-4615-aac1-f90f1c7af698/NIKE+DUNK+LOW+RETRO.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (16, 3, N'40', N'Red', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/1047815c-76e8-435c-b847-aeff3464497a/JORDAN+MVP+92.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (17, 3, N'41', N'Red', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/1047815c-76e8-435c-b847-aeff3464497a/JORDAN+MVP+92.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (18, 3, N'42', N'Red', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/1047815c-76e8-435c-b847-aeff3464497a/JORDAN+MVP+92.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (19, 3, N'43', N'Red', 46, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/1047815c-76e8-435c-b847-aeff3464497a/JORDAN+MVP+92.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (20, 3, N'44', N'Red', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/1047815c-76e8-435c-b847-aeff3464497a/JORDAN+MVP+92.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (21, 3, N'40', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/b2549df0-1a59-4595-a776-ec1dd83dc1e3/JORDAN+MVP+92.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (22, 3, N'41', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/b2549df0-1a59-4595-a776-ec1dd83dc1e3/JORDAN+MVP+92.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (23, 3, N'42', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/b2549df0-1a59-4595-a776-ec1dd83dc1e3/JORDAN+MVP+92.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (24, 3, N'43', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/b2549df0-1a59-4595-a776-ec1dd83dc1e3/JORDAN+MVP+92.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (25, 3, N'44', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/b2549df0-1a59-4595-a776-ec1dd83dc1e3/JORDAN+MVP+92.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (26, 4, N'38', N'Black', 32, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a9491a50-b801-4769-b953-c82615754396/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (27, 4, N'39', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a9491a50-b801-4769-b953-c82615754396/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (28, 4, N'40', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a9491a50-b801-4769-b953-c82615754396/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (29, 4, N'41', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a9491a50-b801-4769-b953-c82615754396/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (30, 4, N'41.5', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a9491a50-b801-4769-b953-c82615754396/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (31, 4, N'38', N'Red', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a0b679f2-bfc7-479a-9936-3b8b4f1a2713/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (32, 4, N'39', N'Red', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a0b679f2-bfc7-479a-9936-3b8b4f1a2713/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (33, 4, N'40', N'Red', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a0b679f2-bfc7-479a-9936-3b8b4f1a2713/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (34, 4, N'41', N'Red', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a0b679f2-bfc7-479a-9936-3b8b4f1a2713/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (35, 4, N'41.5', N'Red', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a0b679f2-bfc7-479a-9936-3b8b4f1a2713/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (36, 4, N'38', N'White', 34, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b4cf9d71-ed13-4a43-997b-a67b25869795/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (37, 4, N'39', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b4cf9d71-ed13-4a43-997b-a67b25869795/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (38, 4, N'40', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b4cf9d71-ed13-4a43-997b-a67b25869795/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (39, 4, N'41', N'White', 34, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b4cf9d71-ed13-4a43-997b-a67b25869795/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (40, 4, N'41.5', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b4cf9d71-ed13-4a43-997b-a67b25869795/W+NIKE+VOMERO+18.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (41, 5, N'S', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/025fcce7-dec4-455d-b089-4a45c4aed01d/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (42, 5, N'M', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/025fcce7-dec4-455d-b089-4a45c4aed01d/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (43, 5, N'L', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/025fcce7-dec4-455d-b089-4a45c4aed01d/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (44, 5, N'XL', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/025fcce7-dec4-455d-b089-4a45c4aed01d/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (45, 5, N'XXL', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/025fcce7-dec4-455d-b089-4a45c4aed01d/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (46, 5, N'S', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/835c0849-7dae-4268-99a0-1ad606e8970f/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (47, 5, N'M', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/835c0849-7dae-4268-99a0-1ad606e8970f/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (48, 5, N'L', N'Black', 34, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/835c0849-7dae-4268-99a0-1ad606e8970f/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (49, 5, N'XL', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/835c0849-7dae-4268-99a0-1ad606e8970f/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (50, 5, N'XXL', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/835c0849-7dae-4268-99a0-1ad606e8970f/AS+M+NK+DF+TEE+RUN+ENERGY+SP25.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (51, 6, N'S', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/aa14fc32-3d0f-4a2a-acd8-6f7b15134e88/AS+M+NK+DF+TEE+HBR+NOVELTY.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (52, 6, N'M', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/aa14fc32-3d0f-4a2a-acd8-6f7b15134e88/AS+M+NK+DF+TEE+HBR+NOVELTY.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (53, 6, N'L', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/aa14fc32-3d0f-4a2a-acd8-6f7b15134e88/AS+M+NK+DF+TEE+HBR+NOVELTY.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (54, 6, N'XL', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/aa14fc32-3d0f-4a2a-acd8-6f7b15134e88/AS+M+NK+DF+TEE+HBR+NOVELTY.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (55, 6, N'XXL', N'White', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/aa14fc32-3d0f-4a2a-acd8-6f7b15134e88/AS+M+NK+DF+TEE+HBR+NOVELTY.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (56, 6, N'S', N'Grey', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/d3587d36-5c4f-4533-aaaf-52f33301bd8d/AS+M+NK+DF+TEE+HBR+NOVELTY.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (57, 6, N'M', N'Grey', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/d3587d36-5c4f-4533-aaaf-52f33301bd8d/AS+M+NK+DF+TEE+HBR+NOVELTY.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (58, 6, N'L', N'Grey', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/d3587d36-5c4f-4533-aaaf-52f33301bd8d/AS+M+NK+DF+TEE+HBR+NOVELTY.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (59, 6, N'XL', N'Grey', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/d3587d36-5c4f-4533-aaaf-52f33301bd8d/AS+M+NK+DF+TEE+HBR+NOVELTY.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (60, 6, N'XXL', N'Grey', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/d3587d36-5c4f-4533-aaaf-52f33301bd8d/AS+M+NK+DF+TEE+HBR+NOVELTY.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (61, 7, N'S', N'Black', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ea2dad46-ba26-486d-99e7-9685ee36d946/M+J+BRK+RLT+JM+SS+CREW.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (62, 7, N'M', N'Black', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ea2dad46-ba26-486d-99e7-9685ee36d946/M+J+BRK+RLT+JM+SS+CREW.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (63, 7, N'L', N'Black', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ea2dad46-ba26-486d-99e7-9685ee36d946/M+J+BRK+RLT+JM+SS+CREW.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (64, 7, N'XL', N'Black', 41, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ea2dad46-ba26-486d-99e7-9685ee36d946/M+J+BRK+RLT+JM+SS+CREW.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (65, 7, N'XXL', N'Black', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ea2dad46-ba26-486d-99e7-9685ee36d946/M+J+BRK+RLT+JM+SS+CREW.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (66, 7, N'S', N'White', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/e971aa1e-0c86-48ac-801c-ab9e19255d59/M+J+BRK+RLT+JM+SS+CREW.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (67, 7, N'M', N'White', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/e971aa1e-0c86-48ac-801c-ab9e19255d59/M+J+BRK+RLT+JM+SS+CREW.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (68, 7, N'L', N'White', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/e971aa1e-0c86-48ac-801c-ab9e19255d59/M+J+BRK+RLT+JM+SS+CREW.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (69, 7, N'XL', N'White', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/e971aa1e-0c86-48ac-801c-ab9e19255d59/M+J+BRK+RLT+JM+SS+CREW.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (70, 7, N'XXL', N'White', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/e971aa1e-0c86-48ac-801c-ab9e19255d59/M+J+BRK+RLT+JM+SS+CREW.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (71, 8, N'S', N'None', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/fc7059f3-6f2d-4c38-a39f-1c5c1e876e74/FCB+M+NK+T90+REMIX+TEE.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (72, 8, N'M', N'None', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/fc7059f3-6f2d-4c38-a39f-1c5c1e876e74/FCB+M+NK+T90+REMIX+TEE.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (73, 8, N'L', N'None', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/fc7059f3-6f2d-4c38-a39f-1c5c1e876e74/FCB+M+NK+T90+REMIX+TEE.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (74, 8, N'XL', N'None', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/fc7059f3-6f2d-4c38-a39f-1c5c1e876e74/FCB+M+NK+T90+REMIX+TEE.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (75, 8, N'XXL', N'None', 40, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/fc7059f3-6f2d-4c38-a39f-1c5c1e876e74/FCB+M+NK+T90+REMIX+TEE.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (76, 9, N'S', N'None', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4637ae5b-1298-4453-aa58-322d8d2958d9/AS+M+NP+DF+3QT+TIGHT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (77, 9, N'M', N'None', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4637ae5b-1298-4453-aa58-322d8d2958d9/AS+M+NP+DF+3QT+TIGHT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (78, 9, N'L', N'None', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4637ae5b-1298-4453-aa58-322d8d2958d9/AS+M+NP+DF+3QT+TIGHT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (79, 9, N'XL', N'None', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4637ae5b-1298-4453-aa58-322d8d2958d9/AS+M+NP+DF+3QT+TIGHT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (80, 9, N'XXL', N'None', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4637ae5b-1298-4453-aa58-322d8d2958d9/AS+M+NP+DF+3QT+TIGHT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (81, 10, N'S', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/37def7c3-f0f3-47d9-8413-7dd605decee4/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (82, 10, N'M', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/37def7c3-f0f3-47d9-8413-7dd605decee4/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (83, 10, N'L', N'Black', 34, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/37def7c3-f0f3-47d9-8413-7dd605decee4/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (84, 10, N'XL', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/37def7c3-f0f3-47d9-8413-7dd605decee4/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (85, 10, N'XXL', N'Black', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/37def7c3-f0f3-47d9-8413-7dd605decee4/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (86, 10, N'S', N'Desert Camo', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/a8f6286b-31fe-4c3e-b4c4-2d4e0587aa6e/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (87, 10, N'M', N'Desert Camo', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/a8f6286b-31fe-4c3e-b4c4-2d4e0587aa6e/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (88, 10, N'L', N'Desert Camo', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/a8f6286b-31fe-4c3e-b4c4-2d4e0587aa6e/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (89, 10, N'XL', N'Desert Camo', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/a8f6286b-31fe-4c3e-b4c4-2d4e0587aa6e/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (90, 10, N'XXL', N'Desert Camo', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/a8f6286b-31fe-4c3e-b4c4-2d4e0587aa6e/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (91, 10, N'S', N'Brown', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/e45cdc72-5982-4135-acc4-145ad06a32f7/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (92, 10, N'M', N'Brown', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/e45cdc72-5982-4135-acc4-145ad06a32f7/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (93, 10, N'L', N'Brown', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/e45cdc72-5982-4135-acc4-145ad06a32f7/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (94, 10, N'XL', N'Brown', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/e45cdc72-5982-4135-acc4-145ad06a32f7/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (95, 10, N'XXL', N'Brown', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/e45cdc72-5982-4135-acc4-145ad06a32f7/M+J+BRK+WVN+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (96, 11, N'S', N'None', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/cb8d04ff-690b-42ca-aa25-dab2dd2ff260/AS+M+NK+DF+TCH+WVN+OH+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (97, 11, N'M', N'None', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/cb8d04ff-690b-42ca-aa25-dab2dd2ff260/AS+M+NK+DF+TCH+WVN+OH+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (98, 11, N'L', N'None', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/cb8d04ff-690b-42ca-aa25-dab2dd2ff260/AS+M+NK+DF+TCH+WVN+OH+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (99, 11, N'XL', N'None', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/cb8d04ff-690b-42ca-aa25-dab2dd2ff260/AS+M+NK+DF+TCH+WVN+OH+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (100, 11, N'XXL', N'None', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/cb8d04ff-690b-42ca-aa25-dab2dd2ff260/AS+M+NK+DF+TCH+WVN+OH+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (101, 12, N'S', N'None', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/4e64459b-ad41-4079-9155-df9477b358d7/M+J+FLT+FLC+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (102, 12, N'M', N'None', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/4e64459b-ad41-4079-9155-df9477b358d7/M+J+FLT+FLC+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (103, 12, N'L', N'None', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/4e64459b-ad41-4079-9155-df9477b358d7/M+J+FLT+FLC+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (104, 12, N'XL', N'None', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/4e64459b-ad41-4079-9155-df9477b358d7/M+J+FLT+FLC+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (105, 12, N'XXL', N'None', 35, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/4e64459b-ad41-4079-9155-df9477b358d7/M+J+FLT+FLC+PANT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (106, 13, N'S/M', N'Black', 50, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ea17ccb2-7bad-4ab0-80a8-db89e1935cc6/U+J+PRO+CAP+S+FB+JUMPMAN.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (107, 13, N'M/L', N'Black', 50, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ea17ccb2-7bad-4ab0-80a8-db89e1935cc6/U+J+PRO+CAP+S+FB+JUMPMAN.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (108, 13, N'L/XL', N'Black', 50, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/ea17ccb2-7bad-4ab0-80a8-db89e1935cc6/U+J+PRO+CAP+S+FB+JUMPMAN.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (109, 13, N'S/M', N'Red', 50, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/7e9bdda8-b98d-4862-bd3a-054026a93ed3/U+J+PRO+CAP+S+FB+JUMPMAN.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (110, 13, N'M/L', N'Red', 50, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/7e9bdda8-b98d-4862-bd3a-054026a93ed3/U+J+PRO+CAP+S+FB+JUMPMAN.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (111, 13, N'L/XL', N'Red', 50, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/7e9bdda8-b98d-4862-bd3a-054026a93ed3/U+J+PRO+CAP+S+FB+JUMPMAN.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (112, 14, N'S', N'White', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/bdc6c613-5d80-465c-b639-eb9c937a5ae8/U+NK+DF+APEX+BKT+SB+NEW+P.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (113, 14, N'M', N'White', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/bdc6c613-5d80-465c-b639-eb9c937a5ae8/U+NK+DF+APEX+BKT+SB+NEW+P.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (114, 14, N'L', N'White', 30, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/bdc6c613-5d80-465c-b639-eb9c937a5ae8/U+NK+DF+APEX+BKT+SB+NEW+P.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (115, 15, N'34-38', N'None', 100, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/65114358-e30e-437e-b20b-27dd1987ace4/U+NK+ED+CRW+1P-144+UPTMPO+PTCH.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (116, 15, N'38-42', N'None', 100, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/65114358-e30e-437e-b20b-27dd1987ace4/U+NK+ED+CRW+1P-144+UPTMPO+PTCH.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (117, 15, N'42-46', N'None', 100, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/65114358-e30e-437e-b20b-27dd1987ace4/U+NK+ED+CRW+1P-144+UPTMPO+PTCH.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (118, 15, N'46-50', N'None', 100, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/65114358-e30e-437e-b20b-27dd1987ace4/U+NK+ED+CRW+1P-144+UPTMPO+PTCH.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (119, 16, N'34-38', N'None', 100, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/67746fd4-7cd3-4e3a-844e-ca600c9b8afe/U+J+ED+PLY+CRW+1PR+-+144+FLT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (120, 16, N'38-42', N'None', 100, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/67746fd4-7cd3-4e3a-844e-ca600c9b8afe/U+J+ED+PLY+CRW+1PR+-+144+FLT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (121, 16, N'42-46', N'None', 100, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/67746fd4-7cd3-4e3a-844e-ca600c9b8afe/U+J+ED+PLY+CRW+1PR+-+144+FLT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (122, 16, N'46-50', N'None', 100, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco,u_126ab356-44d8-4a06-89b4-fcdcc8df0245,c_scale,fl_relative,w_1.0,h_1.0,fl_layer_apply/67746fd4-7cd3-4e3a-844e-ca600c9b8afe/U+J+ED+PLY+CRW+1PR+-+144+FLT.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (123, 17, N'None', N'None', 49, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/842d9279-5e5b-4160-b985-d220f60de229/NK+HAYWARD+FUTURA+BKPK+-+SOLID.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (124, 18, N'None', N'Rose Gold', 50, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/b71d8532-e98c-4418-b85d-7505cc682224/W+NSW+FUTURA365+MINI+BPK-SWIRL.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (125, 18, N'None', N'Sweet Beet', 50, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/c002bdb7-6293-4bd9-abe5-d8a3f8c618c9/W+NSW+FUTURA365+MINI+BPK-SWIRL.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (126, 19, N'None', N'Light Bone', 49, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/0672b208-0685-4f3d-aeca-e851cd13b503/NK+NSW+ESSENTIALS+CROSSBODY.png', 1)
GO
INSERT [dbo].[ProductVariant] ([ProductVariantID], [ProductID], [Size], [Color], [Quantity], [ImageURL], [IsActive]) VALUES (127, 20, N'None', N'Black', 50, N'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/f5a54569-076a-403e-b3ca-bc8567fce677/NK+HERITAGE+S+WAISTPACK.png', 1)
GO
SET IDENTITY_INSERT [dbo].[ProductVariant] OFF
GO
INSERT [dbo].[Staff] ([StaffID], [StaffName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Role], [Status], [PasswordRecoveryToken], [CitizenID], [HireDate]) VALUES (N'S002', N'Nguyen Van U', N'staffu@naikistore.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0911000002', N'MALE', N'Ho Chi Minh City, Vietnam', N'STAFF', N'BANNED', NULL, N'023456789012', CAST(N'2023-02-10T00:00:00.000' AS DateTime))
GO
INSERT [dbo].[Staff] ([StaffID], [StaffName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Role], [Status], [PasswordRecoveryToken], [CitizenID], [HireDate]) VALUES (N'S003', N'Tran Thi V', N'staffv@naikistore.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0911000003', N'FEMALE', N'Da Nang, Vietnam', N'STAFF', N'ACTIVE', NULL, N'034567890123', CAST(N'2023-03-20T00:00:00.000' AS DateTime))
GO
INSERT [dbo].[Staff] ([StaffID], [StaffName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Role], [Status], [PasswordRecoveryToken], [CitizenID], [HireDate]) VALUES (N'S004', N'Le Van W', N'staffw@naikistore.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0911000004', N'MALE', N'Hai Phong, Vietnam', N'STAFF', N'ACTIVE', NULL, N'045678901234', CAST(N'2024-04-05T00:00:00.000' AS DateTime))
GO
INSERT [dbo].[Staff] ([StaffID], [StaffName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Role], [Status], [PasswordRecoveryToken], [CitizenID], [HireDate]) VALUES (N'S005', N'Pham Thi X', N'staffx@naikistore.com', NULL, NULL, N'e10adc3949ba59abbe56e057f20f883e', N'0911000005', N'FEMALE', N'Can Tho, Vietnam', N'STAFF', N'ACTIVE', NULL, N'056789012345', CAST(N'2024-05-12T00:00:00.000' AS DateTime))
GO
INSERT [dbo].[Staff] ([StaffID], [StaffName], [Email], [Avatar], [TokenExpiry], [Password], [Phone], [Gender], [Address], [Role], [Status], [PasswordRecoveryToken], [CitizenID], [HireDate]) VALUES (N'S006', N'Dang Thanh Liem', N'liem20052012@gmail.com', N'1762913302146_Screenshot 2025-05-06 221701.png', CAST(N'2025-11-11T17:44:01.000' AS DateTime), N'$2a$12$ONNzZS/eSHybM7mD9Oy0F.eNIt7PNwQ5l.SM1VuxACxnYCGGxxwD6', N'0772017905', N'MALE', N'Can tho', N'ADMIN', N'ACTIVE', N'248243', N'0922006660012', CAST(N'2025-12-12T00:00:00.000' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Voucher] ON 
GO
INSERT [dbo].[Voucher] ([VoucherID], [Name], [Description], [DiscountPercentage], [MaxReducing], [Code], [Quantity], [ExpiryDate], [IsActive], [MinOrderValue], [MaxUsagePerUser], [UsageCount], [StartDate]) VALUES (12, N'111', N'111', CAST(10.00 AS Decimal(10, 2)), CAST(22000.00 AS Decimal(10, 2)), N'Voo1', 11, CAST(N'2025-02-02T00:00:00.000' AS DateTime), 1, CAST(12000.00 AS Decimal(10, 2)), 1, 0, CAST(N'2025-01-01T00:00:00.000' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[Voucher] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Customer__A9D105345A008365]    Script Date: 11/15/2025 7:45:55 PM ******/
ALTER TABLE [dbo].[Customer] ADD UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Staff__6E49FBEDE05D338C]    Script Date: 11/15/2025 7:45:55 PM ******/
ALTER TABLE [dbo].[Staff] ADD UNIQUE NONCLUSTERED 
(
	[CitizenID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Voucher_Code]    Script Date: 11/15/2025 7:45:55 PM ******/
ALTER TABLE [dbo].[Voucher] ADD  CONSTRAINT [UQ_Voucher_Code] UNIQUE NONCLUSTERED 
(
	[Code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[CartItem] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Customer] ADD  CONSTRAINT [DF__Customer__Statu__3493CFA7]  DEFAULT ('active') FOR [Status]
GO
ALTER TABLE [dbo].[Customer] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Feedback] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[ImportProduct] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[ImportProduct] ADD  DEFAULT ('pending') FOR [Status]
GO
ALTER TABLE [dbo].[ImportProductDetail] ADD  DEFAULT (getdate()) FOR [ImportAt]
GO
ALTER TABLE [dbo].[Order] ADD  DEFAULT ('waiting') FOR [Status]
GO
ALTER TABLE [dbo].[Order] ADD  DEFAULT ('cash') FOR [PaymentMethod]
GO
ALTER TABLE [dbo].[Order] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Product] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Product] ADD  DEFAULT (getdate()) FOR [UpdatedAt]
GO
ALTER TABLE [dbo].[Product] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[ProductVariant] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Staff] ADD  CONSTRAINT [DF__Staff__Statu__3493CFA7]  DEFAULT ('active') FOR [Status]
GO
ALTER TABLE [dbo].[Staff] ADD  DEFAULT (getdate()) FOR [HireDate]
GO
ALTER TABLE [dbo].[Voucher] ADD  DEFAULT (getdate()) FOR [ExpiryDate]
GO
ALTER TABLE [dbo].[CartItem]  WITH CHECK ADD FOREIGN KEY([CustomerID])
REFERENCES [dbo].[Customer] ([CustomerID])
GO
ALTER TABLE [dbo].[CartItem]  WITH CHECK ADD FOREIGN KEY([ProductVariantID])
REFERENCES [dbo].[ProductVariant] ([ProductVariantID])
GO
ALTER TABLE [dbo].[Feedback]  WITH CHECK ADD FOREIGN KEY([CustomerID])
REFERENCES [dbo].[Customer] ([CustomerID])
GO
ALTER TABLE [dbo].[Feedback]  WITH CHECK ADD FOREIGN KEY([ProductID])
REFERENCES [dbo].[Product] ([ProductID])
GO
ALTER TABLE [dbo].[Image]  WITH CHECK ADD FOREIGN KEY([ProductID])
REFERENCES [dbo].[Product] ([ProductID])
GO
ALTER TABLE [dbo].[ImportProduct]  WITH CHECK ADD FOREIGN KEY([StaffID])
REFERENCES [dbo].[Staff] ([StaffID])
GO
ALTER TABLE [dbo].[ImportProductDetail]  WITH CHECK ADD FOREIGN KEY([ImportID])
REFERENCES [dbo].[ImportProduct] ([ImportID])
GO
ALTER TABLE [dbo].[ImportProductDetail]  WITH CHECK ADD FOREIGN KEY([ProductVariantID])
REFERENCES [dbo].[ProductVariant] ([ProductVariantID])
GO
ALTER TABLE [dbo].[Order]  WITH CHECK ADD FOREIGN KEY([CustomerID])
REFERENCES [dbo].[Customer] ([CustomerID])
GO
ALTER TABLE [dbo].[Order]  WITH CHECK ADD FOREIGN KEY([VoucherID])
REFERENCES [dbo].[Voucher] ([VoucherID])
GO
ALTER TABLE [dbo].[Order]  WITH CHECK ADD  CONSTRAINT [FK_Order_StaffID] FOREIGN KEY([StaffID])
REFERENCES [dbo].[Staff] ([StaffID])
GO
ALTER TABLE [dbo].[Order] CHECK CONSTRAINT [FK_Order_StaffID]
GO
ALTER TABLE [dbo].[OrderDetail]  WITH CHECK ADD FOREIGN KEY([OrderID])
REFERENCES [dbo].[Order] ([OrderID])
GO
ALTER TABLE [dbo].[OrderDetail]  WITH CHECK ADD FOREIGN KEY([ProductVariantID])
REFERENCES [dbo].[ProductVariant] ([ProductVariantID])
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD FOREIGN KEY([CategoryID])
REFERENCES [dbo].[Category] ([CategoryID])
GO
ALTER TABLE [dbo].[ProductVariant]  WITH CHECK ADD FOREIGN KEY([ProductID])
REFERENCES [dbo].[Product] ([ProductID])
GO
ALTER TABLE [dbo].[Customer]  WITH CHECK ADD  CONSTRAINT [CK_Customer_Statu] CHECK  (([Status]='banned' OR [Status]='active'))
GO
ALTER TABLE [dbo].[Customer] CHECK CONSTRAINT [CK_Customer_Statu]
GO
ALTER TABLE [dbo].[ImportProduct]  WITH CHECK ADD CHECK  (([Status]='cancelled' OR [Status]='completed' OR [Status]='pending'))
GO
ALTER TABLE [dbo].[Order]  WITH CHECK ADD CHECK  (([PaymentMethod]='cash' OR [PaymentMethod]='bank transfer'))
GO
ALTER TABLE [dbo].[Order]  WITH CHECK ADD  CONSTRAINT [CK__Order__Status__72C60C4A] CHECK  (([Status]='failed' OR [Status]='cancelled' OR [Status]='completed' OR [Status]='shipping' OR [Status]='confirming' OR [Status]='waiting' OR [Status]='pending'))
GO
ALTER TABLE [dbo].[Order] CHECK CONSTRAINT [CK__Order__Status__72C60C4A]
GO
ALTER TABLE [dbo].[Staff]  WITH CHECK ADD  CONSTRAINT [CK_Staff_Statu] CHECK  ((lower([Status])='deleted' OR lower([Status])='banned' OR lower([Status])='active'))
GO
ALTER TABLE [dbo].[Staff] CHECK CONSTRAINT [CK_Staff_Statu]
GO
USE [master]
GO
ALTER DATABASE [NaikiStore] SET  READ_WRITE 
GO
