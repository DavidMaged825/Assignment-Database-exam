CREATE DATABASE SchoolSystem;

use SchoolSystem;

CREATE TABLE Classes (

    id int PRIMARY KEY,
    class_name varchar(100)
);

CREATE TABLE Students (

    id int PRIMARY KEY,
    name varchar(100),
    email varchar(100),
    class_id int,
    CONSTRAINT fk_class
    FOREIGN KEY (class_id)
    REFERENCES Classes(id)
);


