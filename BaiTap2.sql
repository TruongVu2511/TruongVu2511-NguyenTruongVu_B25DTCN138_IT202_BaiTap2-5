select t.full_name, count(c.id) as so_khoa_hoc
from teachers t
left join courses c on t.id = c.teacher_id
group by t.id, t.full_name;

select c.course_name, count(e.id) * c.tuition_fee as tong_doanh_thu
from courses c
left join enrollments e on c.id = e.course_id
group by c.id, c.course_name, c.tuition_fee;

select s.full_name, count(e.course_id) as so_mon
from enrollments e
join students s on e.student_id = s.id
group by s.id, s.full_name
having count(e.course_id) >= 3;

select c.course_name, avg(e.score) as diem_tb
from courses c
join enrollments e on c.id = e.course_id
group by c.id, c.course_name
having avg(e.score) < 5;