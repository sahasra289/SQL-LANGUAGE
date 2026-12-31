<<<<<<< HEAD
-- joins->where->group by->order by-> having
select sum(amount), avg(amount) from transaction where status='success';
select payment_mode, count(status) from transactions where status='success' group by payment_mode;
select city, sum(amount) from transactions where status is not failed group by city order by sum(amount);
select customer_name from transaction group by customer_name having count(txn_id)>1;
select city max(amount) from transactions where sum(amount)>3500 group by city order by city asc having status is success;

select max(price), min(price) from products where category='electronics';
select brand,sum(stock_qty) from products where price>5000 group by brand;
select avg(price) from products where brand !='adidas' group by category order by avg(price) asc;
select brand,sum(stock_qty) from products where sum(stock_qty)>50 group by brand;
select category, max(price) from products where count(product)>1 having stock_qty>=10 group by category order by category desc;

-- from keep_all_table left join operational_table  and from operational_table right join keep_all_table

select c.customer_name,o.product,o.amount from orders o inner join customers c on o.customer_id=c.customer_id;
select c.customer_name,o.product from customers c left join orders o on c.customer_id=o.customer_id;
select c.customer_name,c.city from customers c left join orders o on c.customer_id=o.customer_id where o.order_id is null;
select o.order_id,o.product,c.customer_name from customers c right join orders o on c.customer_id=o.customer_id;
select c.customer_name,sum(o.amount) from customer c inner join orders o on c.customer_id=o.customer_id group by customer_name order by sum(o.amount) desc;

-- having cannot used without group by and is NULL used only when value is unknown

select e.emp_name,d.dept_name,e.salary from employee e inner join departments d on e.dept_id=d.dept_id where e.salary>60000 and e.status = 'Active' order by e.salary;
select d.dept_name, avg(e.salary) from departments d inner join employees e on d.dept_id=e.dept_id where e.status = 'Active' group by d.dept_name;
select d.dept_name, count(e.emp_id) from departments d left join employees e on d.dept_id=e.dept_id group by d.dept_name order by count(e.emp_id) desc;
select d.dept_name, max(e.salary) from departments d inner join employees e on d.dept_id=e.dept_id group by dept_name having sum(e.salary)>130000;
select d.location,sum(e.salary) from departments d inner join employees e on d.dept_id=e.dept_id where e.status is 'Active' group by d.location having count(e.status)>=2 order by d.location asc;

-- Many-to-one relation for all joins concepts

select e.emp_name,d.dept_name from employee e inner join department d on e.dept_id=d.dept_id;
select s.student_name,c.course_name from student s inner join course c on s.course_id=c.course_id;
select b.book_name,a.author_name from book b inner join author a on b.author_id=a.author_id;
select p.patient_name,d.doctor_name from patient p inner join doctor d on p.doctor_id=d.doctor_id;
select c.custome_name,o.order_date from customer c inner join order o on c.customer_id=o.customer_id; 

-- Many-Many relation use bridge function add another table between two tables

select c.customer_name,a.account_type from customer c inner join account a on c.customer_id=a.customer_id;
select s.student_name,c.class_name from student s inner join class c on s.class_no=c.class_no;
select c.customer_name,b.booking_no from booking b inner join customer c on b.customer_id=c.customer_id;
select m.movie_name,t.theater_name from movie m inner join showtime s on m.movie_id=s.movie_id inner join theater t on s.theater_no=t.theater_no;
select r.restaurant_name,o.amount from orders o inner join restaurant r on o.res_id=r.res_id;

-- identify foreign keys and form one-many relation while joining tables && many table should display all columns #from many_table

select m.mobile_type,b.brand_name from brand b inner join mobile m on b.brand_id=m.brand_id;
select f.faculty_name,d.dept_name from faculty f inner join department d on f.dept_id=d.dept_id;
select p.pass_name,t.ticket_no from passengers p inner join tickets t on p.pass_id=t.pass_id;
select f.flight_id,p.pass_name from passengers p inner join flight f on p.flight_id=f.flight_id;
select s.supplier_name, p.product_name from products p inner join supplier s on p.supplier_id=s.supplier_id;

select e.emp_name,p.prj_name from employee e inner join project p on e.prj_id=p.prj_id;
select s.stud_name,e.marks from exams e inner join student s on e.stud_id=s.stud_id;
select do.doct_name,d.dept_name from doctors do inner join department d on do.dept_id=d.dept_id;
select c.customer_name,l.amount from loan l inner join customer c on l.customer_id=c.customer_id;
select e.emp_name,m.manager_name from employee e inner join manager m on e.manager_id=m.manager_id; 

-- group by practice questions <identify: which column need to be group(summarised to one row)>

select dept_name,count(s_id) from students group by dept_name;
select dept_name,count(emp_id) from employees group by dept_name;
select blood_group,count(patient_id) from patient group by blood_group;
select author,count(book_id) from books group by author;
select customer_id, sum(amount) from orders group by customer_id;
select account_type,sum(balance) from accounts group by account_type;
select category,sum(quantity) from stores group by category;
select subject_name,avg(marks) from student group by subject_name;
select room_type,count(booking_id) from hotel group by room_type;
select movie_name,count(ticket_id) from tickets group by movie_name;
select customer_id,count(order_id) from foodstore group by customer_id;
select brand_name,avg(price) from mobile group by brand_name;
select dept_name,count(faculty_id) from faculty group by dept_name;
select player_role,count(player_id) from players group by player_role;
select destination,count(flight_id) from flight group by destination;
select membership_name,count(member_id) from gym group by membership_name;
select railway_no,count(pass_id) from passengers group by railway_no;
select dept_name,max(salary) from employee group by dept_name;
select dept_name,max(marks) from student group by dept_name;
select specilisation,count(doct_id) from doctors group by specilisation;

-- having practice question <hint: having can perform aggregate functions while where can check only condistions>

select dept_name from employees group by dept_name having count(emp_id)>10;
select dept_name from students group by dept_name having count(stud_id)>50;
select authors from author_table group by authors having count(book_id)>5;
select blood_groups from patients group by blood_group having count(patient_id)>20; 
select customer_name from orders group by customer_name having count(order_id)>10;
select room_type from hotel group by room_type having count(book_id)>15;
select brand_name from mobile group by brand_name having avg(price)>30000;
select category from products group by category having sum(quantity)>25;
select dept_name from faculty group by dept_name having count(faculty_id)>8;
select account_type from accounts group by account_type having sum(balance)>10000000;
select movie_name from movie_table group by movie_name having count(ticket_id)>500;
select destination from flights group by destination having count(flight_id)>5;
select dept_name from employee group by dept_name having avg(salary)>60000;
select dept_name from student group by dept_name having avg(marks)>75;

-- aggregate functions
-- count() <hint: no.of column_name>
select count(student_id) from students;
select count(emp_id) from employee;
select count(patient_id) from patients;
select count(book_id) from books;
select count(order_id) from orders;

-- sum() <hint: calculate total>
select sum(salary) from employee;
select sum(quantity) from products;
select sum(balance) from accounts;
select sum(amount) from sales;
select sum(fine) from library;

-- avg() <hint: calculate average>
select avg(marks) from student;
select avg(salary) from employee;
select avg(rent) from rooms;
select avg(price) from smartphone;
select avg(age) from patients;

--max() <hint: find maximum or highest>
select max(salary) from employee;
select max(marks) from student;

-- min() <hint: find minimum or lowest>
select min(salary) from employee;
select product_name,min(price) from products;
=======
-- joins->where->group by->order by-> having
select sum(amount), avg(amount) from transaction where status='success';
select payment_mode, count(status) from transactions where status='success' group by payment_mode;
select city, sum(amount) from transactions where status is not failed group by city order by sum(amount);
select customer_name from transaction group by customer_name having count(txn_id)>1;
select city max(amount) from transactions where sum(amount)>3500 group by city order by city asc having status is success;

select max(price), min(price) from products where category='electronics';
select brand,sum(stock_qty) from products where price>5000 group by brand;
select avg(price) from products where brand !='adidas' group by category order by avg(price) asc;
select brand,sum(stock_qty) from products where sum(stock_qty)>50 group by brand;
select category, max(price) from products where count(product)>1 having stock_qty>=10 group by category order by category desc;

-- from keep_all_table left join operational_table  and from operational_table right join keep_all_table

select c.customer_name,o.product,o.amount from orders o inner join customers c on o.customer_id=c.customer_id;
select c.customer_name,o.product from customers c left join orders o on c.customer_id=o.customer_id;
select c.customer_name,c.city from customers c left join orders o on c.customer_id=o.customer_id where o.order_id is null;
select o.order_id,o.product,c.customer_name from customers c right join orders o on c.customer_id=o.customer_id;
select c.customer_name,sum(o.amount) from customer c inner join orders o on c.customer_id=o.customer_id group by customer_name order by sum(o.amount) desc;

-- having cannot used without group by and is NULL used only when value is unknown

select e.emp_name,d.dept_name,e.salary from employee e inner join departments d on e.dept_id=d.dept_id where e.salary>60000 and e.status = 'Active' order by e.salary;
select d.dept_name, avg(e.salary) from departments d inner join employees e on d.dept_id=e.dept_id where e.status = 'Active' group by d.dept_name;
select d.dept_name, count(e.emp_id) from departments d left join employees e on d.dept_id=e.dept_id group by d.dept_name order by count(e.emp_id) desc;
select d.dept_name, max(e.salary) from departments d inner join employees e on d.dept_id=e.dept_id group by dept_name having sum(e.salary)>130000;
select d.location,sum(e.salary) from departments d inner join employees e on d.dept_id=e.dept_id where e.status is 'Active' group by d.location having count(e.status)>=2 order by d.location asc;

-- Many-to-one relation for all joins concepts

select e.emp_name,d.dept_name from employee e inner join department d on e.dept_id=d.dept_id;
select s.student_name,c.course_name from student s inner join course c on s.course_id=c.course_id;
select b.book_name,a.author_name from book b inner join author a on b.author_id=a.author_id;
select p.patient_name,d.doctor_name from patient p inner join doctor d on p.doctor_id=d.doctor_id;
select c.custome_name,o.order_date from customer c inner join order o on c.customer_id=o.customer_id; 

-- Many-Many relation use bridge function add another table between two tables

select c.customer_name,a.account_type from customer c inner join account a on c.customer_id=a.customer_id;
select s.student_name,c.class_name from student s inner join class c on s.class_no=c.class_no;
select c.customer_name,b.booking_no from booking b inner join customer c on b.customer_id=c.customer_id;
select m.movie_name,t.theater_name from movie m inner join showtime s on m.movie_id=s.movie_id inner join theater t on s.theater_no=t.theater_no;
select r.restaurant_name,o.amount from orders o inner join restaurant r on o.res_id=r.res_id;

-- identify foreign keys and form one-many relation while joining tables && many table should display all columns #from many_table

select m.mobile_type,b.brand_name from brand b inner join mobile m on b.brand_id=m.brand_id;
select f.faculty_name,d.dept_name from faculty f inner join department d on f.dept_id=d.dept_id;
select p.pass_name,t.ticket_no from passengers p inner join tickets t on p.pass_id=t.pass_id;
select f.flight_id,p.pass_name from passengers p inner join flight f on p.flight_id=f.flight_id;
select s.supplier_name, p.product_name from products p inner join supplier s on p.supplier_id=s.supplier_id;

select e.emp_name,p.prj_name from employee e inner join project p on e.prj_id=p.prj_id;
select s.stud_name,e.marks from exams e inner join student s on e.stud_id=s.stud_id;
select do.doct_name,d.dept_name from doctors do inner join department d on do.dept_id=d.dept_id;
select c.customer_name,l.amount from loan l inner join customer c on l.customer_id=c.customer_id;
select e.emp_name,m.manager_name from employee e inner join manager m on e.manager_id=m.manager_id; 

-- group by practice questions <identify: which column need to be group(summarised to one row)>

select dept_name,count(s_id) from students group by dept_name;
select dept_name,count(emp_id) from employees group by dept_name;
select blood_group,count(patient_id) from patient group by blood_group;
select author,count(book_id) from books group by author;
select customer_id, sum(amount) from orders group by customer_id;
select account_type,sum(balance) from accounts group by account_type;
select category,sum(quantity) from stores group by category;
select subject_name,avg(marks) from student group by subject_name;
select room_type,count(booking_id) from hotel group by room_type;
select movie_name,count(ticket_id) from tickets group by movie_name;
select customer_id,count(order_id) from foodstore group by customer_id;
select brand_name,avg(price) from mobile group by brand_name;
select dept_name,count(faculty_id) from faculty group by dept_name;
select player_role,count(player_id) from players group by player_role;
select destination,count(flight_id) from flight group by destination;
select membership_name,count(member_id) from gym group by membership_name;
select railway_no,count(pass_id) from passengers group by railway_no;
select dept_name,max(salary) from employee group by dept_name;
select dept_name,max(marks) from student group by dept_name;
select specilisation,count(doct_id) from doctors group by specilisation;

-- having practice question <hint: having can perform aggregate functions while where can check only condistions>

select dept_name from employees group by dept_name having count(emp_id)>10;
select dept_name from students group by dept_name having count(stud_id)>50;
select authors from author_table group by authors having count(book_id)>5;
select blood_groups from patients group by blood_group having count(patient_id)>20; 
select customer_name from orders group by customer_name having count(order_id)>10;
select room_type from hotel group by room_type having count(book_id)>15;
select brand_name from mobile group by brand_name having avg(price)>30000;
select category from products group by category having sum(quantity)>25;
select dept_name from faculty group by dept_name having count(faculty_id)>8;
select account_type from accounts group by account_type having sum(balance)>10000000;
select movie_name from movie_table group by movie_name having count(ticket_id)>500;
select destination from flights group by destination having count(flight_id)>5;
select dept_name from employee group by dept_name having avg(salary)>60000;
select dept_name from student group by dept_name having avg(marks)>75;

-- aggregate functions
-- count() <hint: no.of column_name>
select count(student_id) from students;
select count(emp_id) from employee;
select count(patient_id) from patients;
select count(book_id) from books;
select count(order_id) from orders;

-- sum() <hint: calculate total>
select sum(salary) from employee;
select sum(quantity) from products;
select sum(balance) from accounts;
select sum(amount) from sales;
select sum(fine) from library;

-- avg() <hint: calculate average>
select avg(marks) from student;
select avg(salary) from employee;
select avg(rent) from rooms;
select avg(price) from smartphone;
select avg(age) from patients;

--max() <hint: find maximum or highest>
select max(salary) from employee;
select max(marks) from student;

-- min() <hint: find minimum or lowest>
select min(salary) from employee;
select product_name,min(price) from products;

>>>>>>> 9c9ac07b9219e496e73621d55081d808f62444f0

-- multiple column ordering use ',' between 

select emp_name from employee order by salary asc;
select Student_name from student order by Student_name asc;
select book_name from books order by pub_year desc;
select patient_name from patients order by age asc;
select prod_name from products order by price desc;
select movie_name from movie order by release_date asc;
select customer_name from customer order by balance desc;
select restuarant_name from restuarant order by rating desc;
select student_name from student order by marks desc;
select room_no from rooms order by room_no asc;
select faculty_name from faculty order by experience desc;
select prod_name from products order by quantity asc;
select player_name from players order by runs desc;
select flight_name from flight order by departure_time asc;
select phone_name from phones order by brand asc, price asc; 


-- where clause <hint: identiify condition>

select * from student where dept_name='CSE';
select emp_name from employee where salary>40000;
select patient_name from patients where age>60;
select book_name from books where author='R.K.Narayan';
select product_name from product where price<10000;
select student_name from students where marks>80;
select customer_name from account where account_type='savings';
select room_no from rooms where room_type='deluxe';
select restaurant_name from restaurant where rating>4.5;
select movie_name from movie where language_name='telugu';
select faculty_name from faculty where qualification='Ph.D';
select player_name from players where role_name='bowler';
select phone_name from phone where manufacture='samsung';
select flight_name from flight where destination='delhi';
select prod_name from products where quantity <20;
select mem_name from memberships where plan='gold';
select train_no from trains where departure_name='hyderabad';
select emp_name from employees where dept_name='HR';
select book_name from books where pub_year=2023;
select doct_name from doctors where specialisation='cardiology';

-- distinct <hint: unique and without null rows>

select distinct dept_name from college;
select distinct dept_name from employee;
select distinct blood_group from patients;
select distinct authors from books;
select distinct city from customers;
select distinct subjects from teacher;
select distinct languages from movie;
select distinct brand from products;
select distinct room_type from hotel;
select distinct cuisines from restaurant;
select distinct account_type from accounts;
select distinct course_name from course;
select distinct destination from travels;
select distinct category from products;
select distinct locations from office;

-- select statement <hint: display columns>
select * from student;
select emp_id,emp_name,salary from employee;
select patient_name,patient_age from patient;
select book_name,author_name from books;
select cust_name,city from customer;
select movie_name,languages,ticket_price from movie;
select teacher_name,subjects from teacher;
select account_name,customer_name,balance from account;
select res_name,rating from restaurant;
select course_id,course_name from course;
select dept_name,dept_location from department;
select flight_no,source,destination from flight;
select room_no,room_type from hotel;
select brand_name,model_name,price from smartphone;
select mem_name,plan from membership;
select fac_name,qualification from faculty;
select player_name,playing_role from players;
select train_name,departure_time from trains;
select event_name,venue,dates from event_handle;
