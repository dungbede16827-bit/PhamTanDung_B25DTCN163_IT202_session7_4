 -- mệnh đề WHERE chỉ lấy giá trị TRUE, do đó ở bài toán 
 -- trên mệnh đề WHERE chỉ lấy những dòng có kết quả là TRUE, nên khi gặp NULL,
 -- câu lệnh NOT IN sẽ loại bỏ sạch tất cả các dòng dữ liệu, dẫn đến tập hợp rỗng.

SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL -- Vá lỗ hổng tại đây
);