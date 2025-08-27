-- SQL CODES INCLUDING PRIMARY AND FOREIGN KEYS
-- 1. Department Table
-- ==============================
CREATE TABLE Department (
    Num_S INT PRIMARY KEY,              
    Dept_Name VARCHAR(255) NOT NULL,    
    Location VARCHAR(255)               
);

-- ==============================
-- 2. Employee Table
-- ==============================
CREATE TABLE Employee (
    Num_E INT PRIMARY KEY,              
    Name VARCHAR(255) NOT NULL,         
    Position VARCHAR(255) NOT NULL,     
    Salary DECIMAL(10, 2) CHECK (Salary >= 0), 
    Department_Num_S INT,               

    CONSTRAINT fk_employee_department
        FOREIGN KEY (Department_Num_S)
        REFERENCES Department(Num_S)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

-- ==============================
-- 3. Project Table
-- ==============================
CREATE TABLE Project (
    Project_ID INT PRIMARY KEY,        
    Project_Name VARCHAR(255) NOT NULL, 
    Budget DECIMAL(12, 2) CHECK (Budget >= 0), 
    Department_Num_S INT,               

    CONSTRAINT fk_project_department
        FOREIGN KEY (Department_Num_S)
        REFERENCES Department(Num_S)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

-- ==============================
-- 4. Employee_Project (Many-to-Many Relationship)
-- ==============================
CREATE TABLE Employee_Project (
    Num_E INT,                          
    Project_ID INT,                     
    Role VARCHAR(255) NOT NULL,         

    PRIMARY KEY (Num_E, Project_ID),    

    CONSTRAINT fk_ep_employee
        FOREIGN KEY (Num_E)
        REFERENCES Employee(Num_E)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_ep_project
        FOREIGN KEY (Project_ID)
        REFERENCES Project(Project_ID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);


--DEFINING DATA TYPE AND CONSTRAINTS

-- ==============================
-- 1. Department Table
-- ==============================
CREATE TABLE Department (
    Num_S INT PRIMARY KEY,              -- Department ID
    Label VARCHAR(255) NOT NULL,        -- Department label/name
    Manager_Name VARCHAR(255) NOT NULL  -- Manager of the department
);

-- ==============================
-- 2. Employee Table
-- ==============================
CREATE TABLE Employee (
    Num_E INT PRIMARY KEY,              -- Employee ID
    Name VARCHAR(255) NOT NULL,         -- Employee name
    Position VARCHAR(255) NOT NULL,     -- Job position
    Salary DECIMAL(10, 2) CHECK (Salary >= 0),  -- Non-negative salary
    Department_Num_S INT,               -- Department reference

    CONSTRAINT fk_employee_department
        FOREIGN KEY (Department_Num_S)
        REFERENCES Department(Num_S)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

-- ==============================
-- 3. Project Table
-- ==============================
CREATE TABLE Project (
    Num_P INT PRIMARY KEY,              -- Project ID
    Title VARCHAR(255) NOT NULL,        -- Project title
    Start_Date DATE NOT NULL,           -- Project start date
    End_Date DATE,                      -- Project end date (can be NULL if ongoing)
    Department_Num_S INT,               -- Department reference

    CONSTRAINT fk_project_department
        FOREIGN KEY (Department_Num_S)
        REFERENCES Department(Num_S)
        ON UPDATE CASCADE
        ON DELETE SET NULL,

    CONSTRAINT chk_project_dates
        CHECK (End_Date IS NULL OR End_Date >= Start_Date) -- ensures logical dates
);

-- ==============================
-- 4. Employee_Project Table
-- ==============================
CREATE TABLE Employee_Project (
    Employee_Num_E INT,                 -- Employee ID
    Project_Num_P INT,                  -- Project ID
    Role VARCHAR(255) NOT NULL,         -- Employee's role in the project

    PRIMARY KEY (Employee_Num_E, Project_Num_P), -- Composite PK

    CONSTRAINT fk_ep_employee
        FOREIGN KEY (Employee_Num_E)
        REFERENCES Employee(Num_E)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_ep_project
        FOREIGN KEY (Project_Num_P)
        REFERENCES Project(Num_P)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
