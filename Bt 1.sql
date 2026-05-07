-- Nguyên nhân lỗi: Toán tử `=` chỉ chấp nhận so sánh 1 giá trị. Khi giảng viên mở thêm khóa học, Subquery trả về nhiều mức giá khác nhau (nhiều dòng), khiến toán tử `=` không thể xử lý và báo lỗi.
-- Cách khắc phục: Thay `=` bằng toán tử `IN` để cho phép so sánh với một danh sách/tập hợp các giá trị.

-- Code vá lỗi:
SELECT title, price
FROM Courses
WHERE price IN (SELECT price FROM Courses WHERE instructor_id = 5);