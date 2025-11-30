-- LIBRARY MANAGEMENT

-- CREATING BRANCH TABLE
DROP TABLE IF EXISTS branch;
CREATE TABLE branch
               (
                   branch_id VARCHAR(10) PRIMARY KEY,
				   manager_id VARCHAR(10),
				   branch_address VARCHAR(50),
				   contact_no VARCHAR(10)

				 );
-- CREATING EMPLOYEE TABLE

CREATE TABLE employee
                    (
                     emp_id VARCHAR(10) PRIMARY KEY,
					 emp_name VARCHAR(20),
					 position VARCHAR(20),
					 salary INT,
					 branch_id VARCHAR(25)
                     );

-- CREATING BOOK TABLE
CREATE TABLE books
                 (
				   isbn VARCHAR(20) PRIMARY KEY,
				   book_title VARCHAR(75 ),
				   category VARCHAR(25),
				   rental_price FLOAT,
				   status VARCHAR(5),
				   author VARCHAR(40),
				   publisher VARCHAR(55)
                 ); 

-- CREATING MEMBERS TABLE
CREATE TABLE members 
                    (
                     member_id VARCHAR(10) PRIMARY KEY,
					 member_name VARCHAR(20),
					 member_address VARCHAR(15),
					 reg_date DATE
                     );

-- CREATING ISSUED_STATUS
CREATE TABLE issued_status
                         (
						 issued_id VARCHAR(15) PRIMARY KEY,
						 issued_member_id VARCHAR(10),
						 issued_book_name VARCHAR(75),
						 issued_date DATE,
						 issued_book_isbn VARCHAR(30),
						 issued_emp_id VARCHAR(10)
						 );

-- CREATING RETURN STATUS
CREATE TABLE return_status
                          (
                           return_id VARCHAR(10) PRIMARY KEY,
						   issued_id VARCHAR(10),
						   return_book_name VARCHAR(10),
						   return_date DATE,
						   return_book_isbn VARCHAR(20)
						   );

-- FOREIGN KEY
ALTER TABLE issued_status
ADD CONSTRAINT fk_members
FOREIGN KEY (issued_member_id)
REFERENCES members(member_id);

ALTER TABLE issued_status
ADD CONSTRAINT fk_books
FOREIGN KEY (issued_book_isbn)
REFERENCES books(isbn);

ALTER TABLE issued_status
ADD CONSTRAINT fk_employee
FOREIGN KEY (issued_emp_id)
REFERENCES employee(emp_id);

ALTER TABLE employee
ADD CONSTRAINT fk_branch
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);

ALTER TABLE return_status
ADD CONSTRAINT fk_issued_status
FOREIGN KEY (issued_id)
REFERENCES issued_status(issued_id);

                          
						 








 