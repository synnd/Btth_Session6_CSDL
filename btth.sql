use session_06;
-- Tạo bảng Danh mục
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

-- Tạo bảng Bài viết
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    cat_id INT -- Khóa ngoại liên kết tới categories
);

-- Chèn dữ liệu mẫu cho Danh mục
INSERT INTO categories (name) VALUES 
('Công nghệ'),   -- ID: 1
('Đời sống'),    -- ID: 2
('Giáo dục'),    -- ID: 3
('Thể thao'),    -- ID: 4
('Ẩm thực');      -- ID: 5 (Danh mục trống)

-- Chèn dữ liệu mẫu cho Bài viết
INSERT INTO posts (title, cat_id) VALUES 
('Lộ diện iPhone 18', 1),
('AI thay đổi thế giới', 1),
('Cách nấu phở ngon', 2),
('Mẹo học tiếng Anh', 3),
('Bài viết không có danh mục 1', NULL), -- Post mồ côi
('Bài viết không có danh mục 2', NULL); -- Post mồ côi

-- câu 1
select 
	p.post_id,
    p.title,
    p.content,
    p.cat_id,
    c.category_id,
    c.name
from posts p
inner join categories c 
on p.cat_id= c.category_id;
-- cau 2 
select 
	p.post_id,
    p.title,
    p.content,
    p.cat_id,
    c.category_id,
    c.name
from posts p
left join categories c 
on p.cat_id= c.category_id;
-- cau 3
select 
	p.post_id,
    p.title,
    p.content,
    p.cat_id,
    c.category_id,
    c.name
from posts p
right join categories c 
on p.cat_id= c.category_id;

-- cau 4
select 
	p.post_id,
    p.title,
    p.content,
    p.cat_id
from posts p
where cat_id is null;
-- cau 5 
select 
	p.post_id,
    p.title,
    p.content,
    p.cat_id,
    c.category_id,
    c.name
from posts p
right join categories c 
on p.cat_id= c.category_id
where title is null;

-- cau 6 
select 
	c.category_id,
    c.name,
    count(p.post_id) 'Số lượng bài viết'
from categories c
left join posts p
on c.category_id= p.cat_id
group by c.category_id,c.name;

-- câu 7
select 
	p.post_id,
	p.title,
    c.name 'Danh mục' 
from posts p
left join categories c
on c.category_id= p.cat_id
where c.name like ('%Công nghệ%');

-- câu 8
select c.name, p.title
from categories c
left join posts p 
on c.category_id = p.cat_id
union -- gộp kết quả của 2 lần select 
select c.name, p.title
from posts p
left join categories c 
on p.cat_id = c.category_id;

-- câu 9 
select c.name,
	count(p.cat_id) 'Tổng bài viết'
from categories c
left join posts p
on c.category_id=p.cat_id
group by c.category_id,c.name
limit 1;

-- câu 10 
select 
	p.post_id,
	p.title,
    c.name 'Danh mục' 
from posts p
left join categories c
on c.category_id= p.cat_id
order by c.name ASC;



