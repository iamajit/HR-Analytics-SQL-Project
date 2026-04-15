
CREATE TABLE [dbo].[Attendance](
	[AttendanceID] [bigint] IDENTITY(1,1) NOT NULL,
	[EmployeeID] [int] NULL,
	[AttendanceDate] [date] NULL,
	[CheckInTime] [datetime] NULL,
	[CheckOutTime] [datetime] NULL,
	[WorkHours] [decimal](5, 2) NULL,
	[OvertimeHours] [decimal](5, 2) NULL,
	[LateMinutes] [int] NULL,
	[EarlyLeaveMinutes] [int] NULL,
	[AttendanceStatus] [nvarchar](20) NULL,
	[WorkLocation] [nvarchar](20) NULL,
	[ShiftName] [nvarchar](50) NULL,
	[CreatedDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[AttendanceID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Departments](
	[DepartmentID] [int] IDENTITY(1,1) NOT NULL,
	[DepartmentName] [nvarchar](100) NOT NULL,
	[DepartmentHeadID] [int] NULL,
	[Budget] [decimal](18, 2) NULL,
	[Location] [nvarchar](100) NULL,
	[CreatedDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[DepartmentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Employees](
	[EmployeeID] [int] IDENTITY(1,1) NOT NULL,
	[EmployeeCode] [nvarchar](20) NOT NULL,
	[FirstName] [nvarchar](50) NULL,
	[LastName] [nvarchar](50) NULL,
	[Gender] [nvarchar](10) NULL,
	[DateOfBirth] [date] NULL,
	[Email] [nvarchar](100) NULL,
	[PhoneNumber] [nvarchar](20) NULL,
	[Address] [nvarchar](255) NULL,
	[City] [nvarchar](50) NULL,
	[State] [nvarchar](50) NULL,
	[Country] [nvarchar](50) NULL,
	[HireDate] [date] NULL,
	[JobTitle] [nvarchar](100) NULL,
	[DepartmentID] [int] NULL,
	[ManagerID] [int] NULL,
	[EmploymentStatus] [nvarchar](20) NULL,
	[Salary] [decimal](18, 2) NULL,
	[BonusEligible] [bit] NULL,
	[WorkMode] [nvarchar](20) NULL,
	[LastPromotionDate] [date] NULL,
	[CreatedDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[EmployeeID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[EmployeeCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Leave_Records](
	[LeaveID] [bigint] IDENTITY(1,1) NOT NULL,
	[EmployeeID] [int] NULL,
	[LeaveType] [nvarchar](50) NULL,
	[LeaveStartDate] [date] NULL,
	[LeaveEndDate] [date] NULL,
	[TotalDays]  AS (datediff(day,[LeaveStartDate],[LeaveEndDate])+(1)),
	[LeaveReason] [nvarchar](255) NULL,
	[ApprovalStatus] [nvarchar](20) NULL,
	[ApprovedBy] [int] NULL,
	[AppliedDate] [date] NULL,
	[CreatedDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[LeaveID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Payroll](
	[PayrollID] [bigint] IDENTITY(1,1) NOT NULL,
	[EmployeeID] [int] NULL,
	[PayMonth] [int] NULL,
	[PayYear] [int] NULL,
	[BasicSalary] [decimal](18, 2) NULL,
	[HRA] [decimal](18, 2) NULL,
	[Allowances] [decimal](18, 2) NULL,
	[Bonus] [decimal](18, 2) NULL,
	[Deductions] [decimal](18, 2) NULL,
	[TaxAmount] [decimal](18, 2) NULL,
	[NetSalary]  AS ((((([BasicSalary]+[HRA])+[Allowances])+[Bonus])-[Deductions])-[TaxAmount]),
	[PaymentDate] [date] NULL,
	[PaymentMode] [nvarchar](50) NULL,
	[BankName] [nvarchar](100) NULL,
	[AccountNumber] [nvarchar](50) NULL,
	[IFSCCode] [nvarchar](20) NULL,
	[PayrollStatus] [nvarchar](20) NULL,
	[CreatedDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[PayrollID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
CREATE TABLE [dbo].[Performance_Reviews](
	[ReviewID] [bigint] IDENTITY(1,1) NOT NULL,
	[EmployeeID] [int] NULL,
	[ReviewPeriod] [nvarchar](50) NULL,
	[ReviewYear] [int] NULL,
	[KPI_Score] [decimal](5, 2) NULL,
	[AttendanceScore] [decimal](5, 2) NULL,
	[ProductivityScore] [decimal](5, 2) NULL,
	[ManagerFeedback] [nvarchar](500) NULL,
	[PromotionRecommended] [bit] NULL,
	[Rating] [nvarchar](20) NULL,
	[CreatedDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[ReviewID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Attendance] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Departments] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Employees] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Leave_Records] ADD  DEFAULT (getdate()) FOR [AppliedDate]
GO
ALTER TABLE [dbo].[Leave_Records] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Payroll] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Performance_Reviews] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO
ALTER TABLE [dbo].[Attendance]  WITH CHECK ADD  CONSTRAINT [FK_Attendance_Employee] FOREIGN KEY([EmployeeID])
REFERENCES [dbo].[Employees] ([EmployeeID])
GO
ALTER TABLE [dbo].[Attendance] CHECK CONSTRAINT [FK_Attendance_Employee]
GO
ALTER TABLE [dbo].[Employees]  WITH CHECK ADD  CONSTRAINT [FK_Employee_Department] FOREIGN KEY([DepartmentID])
REFERENCES [dbo].[Departments] ([DepartmentID])
GO
ALTER TABLE [dbo].[Employees] CHECK CONSTRAINT [FK_Employee_Department]
GO
ALTER TABLE [dbo].[Leave_Records]  WITH CHECK ADD  CONSTRAINT [FK_Leave_Employee] FOREIGN KEY([EmployeeID])
REFERENCES [dbo].[Employees] ([EmployeeID])
GO
ALTER TABLE [dbo].[Leave_Records] CHECK CONSTRAINT [FK_Leave_Employee]
GO
ALTER TABLE [dbo].[Payroll]  WITH CHECK ADD  CONSTRAINT [FK_Payroll_Employee] FOREIGN KEY([EmployeeID])
REFERENCES [dbo].[Employees] ([EmployeeID])
GO
ALTER TABLE [dbo].[Payroll] CHECK CONSTRAINT [FK_Payroll_Employee]
GO
ALTER TABLE [dbo].[Performance_Reviews]  WITH CHECK ADD  CONSTRAINT [FK_Performance_Employee] FOREIGN KEY([EmployeeID])
REFERENCES [dbo].[Employees] ([EmployeeID])
GO
ALTER TABLE [dbo].[Performance_Reviews] CHECK CONSTRAINT [FK_Performance_Employee]
GO
