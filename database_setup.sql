-- Library Management System Database Setup
-- Run this script in MySQL Workbench to create the database and tables

-- Create the database
CREATE DATABASE IF NOT EXISTS `library`;
USE `library`;

-- Create login table for user authentication
CREATE TABLE IF NOT EXISTS `login` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `userid` VARCHAR(50) NOT NULL,
  `password` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id`)
);

-- Create student table
CREATE TABLE IF NOT EXISTS `student` (
  `id` VARCHAR(50) NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  `course` VARCHAR(50),
  `branch` VARCHAR(50),
  `semester` VARCHAR(20),
  PRIMARY KEY (`id`)
);

-- Create book table
CREATE TABLE IF NOT EXISTS `book` (
  `id` VARCHAR(50) NOT NULL,
  `name` VARCHAR(200) NOT NULL,
  `publisher` VARCHAR(100),
  `price` VARCHAR(20),
  `year` VARCHAR(10),
  `status` VARCHAR(20) DEFAULT 'NotIssue',
  `issue` VARCHAR(50) DEFAULT '',
  `due` VARCHAR(50) DEFAULT '',
  `studentid` VARCHAR(50) DEFAULT '',
  PRIMARY KEY (`id`)
);

-- Insert default admin user (userid: admin, password: 1234)
INSERT INTO `login` (`userid`, `password`) VALUES ('admin', '1234');

-- Optional: Insert sample data
-- INSERT INTO `student` (`id`, `name`, `course`, `branch`, `semester`) VALUES 
-- ('S001', 'John Doe', 'B.Tech', 'Computer Science', '5'),
-- ('S002', 'Jane Smith', 'B.Tech', 'Electronics', '3');

-- INSERT INTO `book` (`id`, `name`, `publisher`, `price`, `year`, `status`) VALUES 
-- ('B001', 'Introduction to Java', 'Tech Publishers', '500', '2023', 'NotIssue'),
-- ('B002', 'Data Structures', 'Academic Press', '650', '2022', 'NotIssue');
