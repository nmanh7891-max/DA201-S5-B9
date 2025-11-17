select film_id,title,rating,length,rental_rate from sakila.film
order by (rating = 'PG' or rating = 'G') and Length > 100 and rental_rate >= 2.99 desc;
set sql_safe_updates = 0;
update sakila.film
set rental_rate = rental_rate / 2
where (rating = 'PG' or rating = 'G') and length > 100 and rental_rate >= 2.99;
/*
Nhiệm vụ 3: Thiết kế Kế hoạch "Hoàn tác" và Phân tích Rủi ro
Rủi ro: Nếu câu lệnh update được chạy mà không có WHERE hoặc WHERE sai, tất cả phim có thể bị giảm giá sai,
dẫn đến doanh thu bị giảm mạnh không mong muốn. Việc cập nhật sai dữ liệu hàng loạt có thể gây mất lòng tin
khách hàng và khó khăn trong quản lý tồn kho.
Kế hoạch Hoàn tác (Rollback Plan):
- Trước khi chạy UPDATE, tốt nhất nên tạo một cột mới original_rental_rate để lưu giá gốc.
- Nếu UPDATE bị sai, có thể khôi phục giá thuê cũ bằng lệnh:
- Nếu không có cột lưu giá gốc, cần có backup database trước khi chạy lệnh để khôi phục.
Đề xuất cải tiến:
1. Tạo cột original_rental_rate để lưu giá thuê ban đầu trước khi chạy bất kỳ chiến dịch giảm giá nào.
2. Luôn chạy SELECT kiểm tra danh sách phim trước khi UPDATE.
3. Sử dụng transaction: BEGIN TRANSACTION; ... COMMIT; hoặc ROLLBACK; nếu phát hiện lỗi trong quá trình cập nhật.
Kết luận:
- Việc lập kế hoạch rollback và lưu trữ giá gốc giúp đảm bảo an toàn dữ liệu, giảm rủi ro kinh doanh và nâng cao quy trình quản trị dữ liệu chuyên nghiệp.
*/
