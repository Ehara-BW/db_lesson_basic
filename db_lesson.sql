-- Q1
create table `departments` (
department_id int unsigned not null auto_increment primary key,
`name` varchar(20) not null,
created_at timestamp default current_timestamp,
updated_at timestamp default current_timestamp on update current_timestamp
);

-- Q2
alter table people add column department_id int unsigned after email;

-- Q3
INSERT INTO departments (
department_id, `name`)
VALUES
(1, '営業'),
(2, '開発'),
(3, '経理'),
(4, '人事'),
(5, '情報システム');

insert into people (`name`, department_id)
values
('山本翼', 1),
('佐藤美優', 1),
('渡辺大輝', 1),
('高橋玲奈', 2),
('伊藤陸', 2),
('松本悠真', 2),
('中村紗季', 2),
('藤井健太', 3),
('石井花音', 4),
('小林瞬', 5);

-- 性別と年齢の入力を忘れたので、レコードを更新しました。
update people
set gender = case person_id
when 7 then 1
when 8 then 2
when 9 then 1
when 10 then 2
when 11 then 1
when 12 then 1
when 13 then 2
when 14 then 1
when 15 then 2
when 16 then 1
end,
age = case person_id
when 7 then 25
when 8 then 30
when 9 then 35
when 10 then 40
when 11 then 45
when 12 then 50
when 13 then 20
when 14 then 28
when 15 then 34
when 16 then 48
end
where person_id in (7, 8, 9, 10, 11, 12, 13, 14, 15, 16);


insert into reports
(person_id, content)
values
(7, '新規顧客3件を獲得しました'),
(8, '顧客2件に訪問し商談実施'),
(9, '契約条件を再調整しました'),
(10, '重要バグを修正しました'),
(11, '新機能の実装が完了です'),
(12, '顧客要望をもとに設計中'),
(13, '単体テストを開始しました'),
(14, '4件分の請求書を送付済み'),
(15, '求職者3名と面接しました'),
(16, '新PC5台を設定しました');

-- Q4
-- department_idがnullのレコードを確認　↓
select person_id from people where department_id is null;

update people
set department_id = case person_id
when 1 then 1
when 2 then 1
when 3 then 2
when 4 then 2
when 5 then 3
when 6 then 4
end
where person_id in (1, 2, 3, 4, 5, 6);

-- Q5
select `name`, age from people
where gender = 1
order by age desc;

-- Q6
peopleテーブルの、カラムが`department_id` = 1 であるレコードから、`name`, `email`, `age`の3つのカラムの値を抽出し、`created_at`のカラムを基準に昇順で表示させる。

-- Q7
select `name` from people
where (gender = 2 and age between 20 and 29)
or (gender = 1 and age between 40 and 49);

-- Q8
select * from people
where department_id = 1
order by age;

-- Q9
select avg(age) as average_age
from people
where department_id = 2 and gender = 2;

-- Q10
select p.`name`, d.`name` as department_name, r.content
from people p
join reports r on p.person_id = r.person_id
join departments d on p.department_id = d.department_id
where r.content is not null;

-- Q11
select p.`name`
from people p
left outer join reports r
using(person_id)
where r.content is null;
