select *
  from employees;

select *
  from job_history;
select *
  from departments;
select department_name "nume dep",
       mananager_id "Manager",
       location_id locatie
  from departments;

  --sa se afiseze numele anagajatiolor sis sasalariul calculat cu comision

select first_name
       || ' '
       || last_name nume,
       salary salariu,
       commission_pct,
       salary + salary * nvl(
          commission_pct,
          0
       ) venit
  from employees;
--null operator  expresie sse evaalueaaaza null
--expresie operator null 


--sa se afsseeze doar angajatii care castiga comision
select first_name
       || ' '
       || last_name nume,
       salary salariu,
       commission_pct,
       salary + salary * commission_pct venit
  from employees
 where commission_pct > 0;

--sa se afsseeze doar angajatii care nu castiga comision
select first_name
       || ' '
       || last_name nume,
       salary salariu,
       commission_pct
  from employees
--where commission_pct <> NULL NUUU!
 where commission_pct is null;

--sa se afiseze departemanetele pt care este cunoscut managerul
select department_id,
       department_name
  from departments
 where manager_id is not null;


select distinct hire_date,
                department_id
  from employees;


select last_name,
       first_name,
       hire_date
  from employees
 where hire_date >= to_date('23-11-13','dd-mm-yy')
   and hire_date < to_date('14-11-14','dd-mm-yy');


select last_name,
       first_name,
       hire_date
  from employees
 where hire_date between to_date('23-11-13','dd-mm-yy') and to_date('14-11-14','dd-mm-yy');


--sa se afiseze angajatii care au venitul  intre 8000 si 11000 sau lucreaza in departamentele 50 sau 1
--sa se afiseze numele concatenat , venitul, data angajarii in format an luna zi

select first_name
       || ' '
       || last_name nume,
       salary + ( salary * nvl(
          commission_pct,
          0
       ) ) venit,
       to_char(
          hire_date,
          'yy-mm-dd'
       ) "data angajarii",
       department_id as " Departments"
  from employees
 where ( salary + ( salary * nvl(
   commission_pct,
   0
) ) between 8000 and 11000 )
    or deparment_id in ( 10,
                         50 )
 order by "Departments",
          1;


--sa se afiseze drepartemanetele in care lucreaza angajati
select department_name
  from departments
 where department_id not in (
   select distinct department_id
     from employees
    where department_id is not null
);


select e.last_name,
       e.first_name,
       d.department_name,
       e.department_id,
       d.department_id
  from departments d,
       employees e
 where d.department_id = e.department_id
 order by 3;

--sa ses afiseze ppt fiecare anjaagaat numele cocncatenaa cu prenumele
--si  denumirea jobului actuaal, codul jobului actual employees.job_id

select e.*,
       j.*
  from employees e,
       jobs j;

select e.first_name
       || ' '
       || e.last_name nume_angajat,
       j.job_title
  from employees e,
       jobs j
 where e.job_id = j.job_id;

--sa se afiseze departamentele din Germania
--si dupa din United Kindom


select d.department_name,
       l.country_id
  from departments d,
       locations l
 where d.location_id = l.location_id
   and l.country_id in (
   select country_id
     from countries
    where lower(country_name) = '%germany%'
);

select d.department_name,
       l.country_id
  from departments d,
       locations l
 where d.location_id = l.location_id
   and l.country_id in (
   select country_id
     from countries
    where lower(country_name) like 'united kingdom%'
);


select d.department_name,
       l.country_id,
       c.country_name
  from departments d,
       locations l,
       countries c
 where d.location_id = l.location_id
   and l.country_id = c.country_id
   and lower(c.country_name) = 'germany';


--sa se afiseze pt angajatii care au un job care contine in denumire 'account', numele, orasul city


select e.last_name,
       e.first_name,
       l.city,
       e.job_id,
       j.job_title
  from departments d,
       locations l,
       employees e,
       jobs j
 where d.location_id = l.location_id
   and e.department_id = d.department_id
   and e.job_id = j.job_id;

--sa se afiseze pt angajatii care au un job care contine in denumire 'account' sau 'representative', numele, orasul city

select e.last_name,
       e.first_name,
       l.city,
       e.job_id,
       j.job_title
  from departments d,
       locations l,
       employees e,
       jobs j
 where d.location_id = l.location_id
   and e.department_id = d.department_id
   and e.job_id = j.job_id
   and ( j.job_title like '%account%'
    or j.job_title like '%representative%' );

--sa se aafiseze pt fiecare angajat numele si denumirea unui job avut anterior.
--job_history.job_id job_history.employee_id



select e.first_name,
       j.job_title
  from employees e
  join job_history jh
on e.employee_id = jh.employee_id
  join jobs j
on jh.job_id = j.job_id;



select avg(salary),
       sum(salary)
  from employees e
  join departments d
on e.department_id = d.department_id
 where d.department_name = 'Executive';

--sa se afiseze angajatii(nume, pprenume, salariu calculat cu comision) pt 
--angajatii care au un venit mai mare decat media veniturior angajatilor al caror job incepe cu HR


 --sa se afiseze clientii care au cumpaarat ce mai scump pproduss(nume, prenume..)

select distinct c.full_name
  from customers c
  join orders o
on c.customer_id = o.customer_id
  join order_items oi
on o.order_id = oi.order_id
 where oi.unit_price = (
   select max(unit_price)
     from order_items
);