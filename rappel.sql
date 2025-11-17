CREATE DATABASE rappel_db;

USE rappel_db;
CREATE TABLE Employee (
    id AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    contact_type VARCHAR(50) NOT NULL,
    salary INT NOT NULL,
    team_id INT,
    FOREIGN KEY (team_id) REFERENCES Team(id)
);

CREATE TABLE Team (
    id AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE Leave (
    id AUTO_INCREMENT PRIMARY KEY,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    employee_id INT,
    FOREIGN KEY (employee_id) REFERENCES Employee(id)
);


SELECT id, first_name, last_name FROM Employee WHERE team_id is null;

SELECT e.id, e.first_name, e.last_name FROM Employee e LEFT JOIN Leave l ON e.id = l.employee_id WHERE l.id IS NULL;

SELECT id, start_date, end_date, employee_id FROM Leave ;

SELECT contact_type, COUNT(*) as count FROM Employee GROUP BY contact_type;

SELECT COUNT(*) as employee_in_leave FROM Leave WHERE CURDATE() BETWEEN start_date AND end_date;

SELECT e.id, e.first_name, e.last_name, t.name as team_name FROM Employee e LEFT JOIN Team t ON e.team_id = t.id INNER JOIN Leave l ON e.id = l.employee_id WHERE CURDATE() BETWEEN l.start_date AND l.end_date;
