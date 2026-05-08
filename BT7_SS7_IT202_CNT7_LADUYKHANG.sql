-- Ta dùng Scalar Subquery bên trong SELECT để lấy ra một giá trị duy nhất — ở đây là giá trung bình của toàn bộ khóa học.

-- Vì sao cách này giải quyết được bài toán?
-- Query chính vẫn lấy chi tiết từng khóa học (title, price)
-- Scalar Subquery cung cấp thêm thông tin tổng quan toàn hệ thống (giá trung bình toàn sàn)
-- Không cần GROUP BY, nên dữ liệu không bị gộp thành 1 dòng

-- => Kết quả: mỗi khóa học vừa giữ được thông tin riêng, vừa so sánh được với mặt bằng chung.

-- Câu lệnh SQL chuẩn
SELECT 
    title,
    price,
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;