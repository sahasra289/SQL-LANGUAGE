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

-- AND <hint: and , tow or more conditions>

select emp_name from employee where dept_name='IT' and salary>50000;
select stud_name from students where dept_name='CSE' and marks>80;
select patient_name from patient where age>60 and blood_group='O+';

-- OR / IN when value lies in set of values <if any keyword matches with colname the use`colname`>

select book_name from books where author in ('R.K.Narayan', 'Chetan Bhagat');
select cust_name from customers where account_type in ('saving', 'current');
select movie_name from movie where `language` in ('telugu','hindi');
select room_no from hotel where room_type in ('standard','deluxe','suite');
select rest_name from hotel where city in ('hyderabad','bengaluru','chennai');
select emp_name from employee where dept_name in ('HR','finance','marketing');

-- between and operator when values lies in between of two values

select phone_name from phones where price between 15000 and 30000;
select stud_name from students where marks between 70 and 90;
select emp_name from employee where salary between 40000 and 70000;

-- like to get string patterns <use where when u use like>

select stud_name from student where stud_name like 'A%';
select emp_name from employee where emp_name like '% Kumar';
select book_name from books where book_name like '%SQL%';

-- is NULL check where the column is null(not existed in tab)

select emp_name from employee where manager_id is null;
select patient_name from patients where phone_no is null;

-- set operation <hint: combines two tables using union,union all, insert,except>
select p.emp_name from permanent_emp p union select c.emp_name from contract_emp c;
select c.stud_name from cse_dept c union select e.stud_name from ece_dept e;
select i.pat_name from in_pat i union all select o.pat_name from out_pat o;
select s.acc_id from saving_acc s intersect select c.acc_id from currect_acc c;
select s.stud_name from sport_stud s intersect select n.stud_name from nss_stud n;
select c.stud_name from cse_stud c except select p.stud_name from placement_stud p;
select s.stud_name from student s except select a.stud_name from assignment_name a;
select d.doc_name from doctors d except select du.doc_name from duty_doc du where `day`=CURDATE();
SELECT l.cus_name from loan l intersect select c.cus_name from credit c;
select c.emp_name from curr_emp c except select r.emp_name from register r;

-- cannot write multiple constraints together, check(--), default(--), use date datatype for dates
1. primary key
2. primary key
3. not null
4. unique
5. primary key
6. check (salary>=15000);
7. branch_name varchar(10) check branch_name in ('CSE','ECE','EEE','MECH')
8. gender_name varchar(10) check gender_name in ('male','female','others')
9. price int check (price>0)
10. foreign key
11. foreign key
12. primary key
13. auto increment;
14. default ('pending');
15. joining_date date default (curdate());
16. primary key 
17. primary key
18. unique 
19. primary key
20. primary key


-- view <hint: select required col into a table> drop: syntax drop view table_name replace exsisting view:syntax create or replace view table_name as select... rename-to 
create view HR_staff as select emp_id,emp_name,dept_name from employee;
create view faculty_view as select stud_id,stud_name,dept_name from student;
create view receiption_staff as select pat_id,pat_name,doct_ass from patient;
create view library_stud as select book_id,title,author from books;
create view customer_care as select cust_id,cust_name,acc_type from customer;
create view reception_desk as select room_no,room_type,`status` from hotel;
create view supermarket as select prod_name,cat,price from products;
create view university as select facult_id,faculty_name,dept_name from faculty;
create view booking as select movie_name,lan,ticket_price from movie;
create view store_view as select brand_name,model_name,price from smartphone;
create view reservation as select train_no,train_name,dept_time from train;
drop view employee_view; 
create or replace view student_details_view as select stud_id,stud_name from student; 
rename table student_view to student_details;

-- indexes used for increase search performance '''<one cmd sorts entire column>'''
-- drop: syntax drop index indx_name tab_name
-- instead of searching for evry value that match with key takes long time instead assigning pointers in sorted way easy search
-- mysql maintains a balanced tree behind scene for easy navigation <for any balanced tree elements first need to be in sorted> -> only possible indexes
create index cust_idn on customer(cust_id);
create index s_idn on student(s_id);
create index p_idn on patient(p_id);
create index book_tiles on book(book_title);
create index acc_non on account(acc_no);
create index prod_non on product(prod_no);
create index model_names on phone(model_name);
create index res_namex on restaurant(res_name);
create index movie_namex on movie(movie_name);
create index ticket_non on booking(ticket_no);
drop index ticket_non on booking;

-- sequence works for oracle not mysql-auto_increment  
-- mysql: emp_seq int primary key auto increment;
create sequence emp_seq start with 1 increment by 1;
create sequence book_seq start with 1 increment by 1;
insert into room values(room_id.nextval,room_name);
drop sequence emp_seq;

-- synonyms <diff name for table> <hint: use view>
create view EMP as select * from employee; -- mysql supports
create view STD as select * from student;
drop view EMP; 
