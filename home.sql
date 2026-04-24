CREATE TABLE janr (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(50) NOT NULL);

CREATE TABLE author (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(50) NOT NULL );

CREATE TABLE book (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(50) NOT NULL, price REAL, amount INT,
j_id INT, a_id INT,
FOREIGN KEY (j_id) REFERENCES janr(id) ON DELETE CASCADE ON UPDATE CASCADE,
FOREIGN KEY (a_id) REFERENCES author(id) ON DELETE CASCADE ON UPDATE CASCADE);


INSERT INTO janr(name) VALUES("DRAMMA"), ("KOMEDIYA"), ("TARIXIY"), ("ERTAK");
INSERT INTO author(name) VALUES("Alisher Navoiy"), ("Tolstoy"), ("SHeksper"), ("Agata K");

INSERT INTO book(name, price, amount, j_id, a_id) VALUES("Atom Odatlar", 50000, 20, 1, 3);
INSERT INTO book(name, price, amount, j_id, a_id) VALUES("Power", 30000, 2, 3, 3);
INSERT INTO book(name, price, amount, j_id, a_id) VALUES("Mindfullness", 35000, 1, 2, 1);
INSERT INTO book(name, price, amount, j_id, a_id) VALUES("Hamsa", 300000, 25, 1, 1);
INSERT INTO book(name, price, amount, j_id, a_id) VALUES("Oq kechalar", 1000, 205, 4, 2);
INSERT INTO book(name, price, amount, j_id, a_id) VALUES("Harry Potter", 25000, 5, 1, 3);
INSERT INTO book(name, price, amount, j_id, a_id) VALUES("Norveg Ormoni", 500000, 2, 3, 2);
INSERT INTO book(name, price, amount, j_id, a_id) VALUES("12 yil qullikda", 10000, 15, 3, 1);
INSERT INTO book(name, price, amount, j_id, a_id) VALUES("Jangchi", 54000, 21, 2, 4);
INSERT INTO book(name, price, amount, j_id, a_id) VALUES("Jinoyat va jazo", 30000, 10, 1, 4);

SELECT * FROM book AS b
INNER JOIN janr AS j
ON b.j_id = j.id;

SELECT * FROM book AS b
INNER JOIN janr AS j
ON b.j_id = j.id
INNER JOIN author AS a
ON b.a_id = a.id;

-- 1
select j.name from book as b
inner join author as a on b.a_id = a.id
inner join janr as j on b.j_id = j.id 
where a.name = "Alisher Navoiy";
+----------+
| name     |
+----------+
| KOMEDIYA |
| DRAMMA   |
| TARIXIY  |
+----------+

-- 2
select a.name as author, j.name as janrlar from book as B
inner join author as a on b.a_id = a.id
inner join janr as j on b.j_id = j.id
group by a.name, j.name;
+----------------+----------+
| author         | janrlar  |
+----------------+----------+
| Alisher Navoiy | KOMEDIYA |
| Alisher Navoiy | DRAMMA   |
| Alisher Navoiy | TARIXIY  |
| Tolstoy        | ERTAK    |
| Tolstoy        | TARIXIY  |
| SHeksper       | DRAMMA   |
| SHeksper       | TARIXIY  |
| Agata K        | KOMEDIYA |
| Agata K        | DRAMMA   |
+----------------+----------+

-- 3
select a.name as author, j.name as janrlar, count(b.id) as "kitonlar soni" from book as b
inner join author as a on b.a_id = a.id
inner join janr as j on b.j_id = j.id
group by a.name, j.name;
+----------------+----------+---------------+
| author         | janrlar  | kitonlar soni |
+----------------+----------+---------------+
| Alisher Navoiy | KOMEDIYA |             1 |
| Alisher Navoiy | DRAMMA   |             1 |
| Alisher Navoiy | TARIXIY  |             1 |
| Tolstoy        | ERTAK    |             1 |
| Tolstoy        | TARIXIY  |             1 |
| SHeksper       | DRAMMA   |             2 |
| SHeksper       | TARIXIY  |             1 |
| Agata K        | KOMEDIYA |             1 |
| Agata K        | DRAMMA   |             1 |
+----------------+----------+---------------+

-- 4
select j.name, count(*) from book as b 
inner join janr as j on b.j_id = j.id
group by j.name order by count(*) desc limit 1;
+--------+----------+
| name   | count(*) |
+--------+----------+
| DRAMMA |        4 |
+--------+----------+

-- 6
select a.name as author, sum(b.amount) as "sotilgan kitoblar" from book as b
inner join author as a on b.a_id = a.id
group by a.name order by sum(b.amount) desc limit 1;
+---------+-------------------+
| author  | sotilgan kitoblar |
+---------+-------------------+
| Tolstoy |               207 |
+---------+-------------------+