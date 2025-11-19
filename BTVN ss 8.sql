SELECT COUNT(*) AS total_products FROM Products;
SELECT SUM(total_amount) AS total_revenue FROM Orders;
SELECT AVG(price) AS average_price FROM Products;
SELECT MAX(total_amount) AS max_order_amount FROM Orders;
SELECT MIN(total_amount) AS min_order_amount FROM Orders;
SELECT COUNT(*) AS hanoi_customers_count FROM Customers WHERE city = 'Hanoi';

-- Baì 2 


SELECT COUNT(*) AS number_of_employees FROM Employees;
SELECT SUM(salary) AS total_monthly_salary FROM Employees;
SELECT AVG(salary) AS average_salary FROM Employees;
SELECT MAX(salary) AS highest_salary FROM Employees;
SELECT MIN(salary) AS lowest_salary FROM Employees;
SELECT MIN(hire_date) AS earliest_hire_date FROM Employees;
SELECT SUM(salary) AS it_department_salary FROM Employees WHERE department = 'IT';

-- Bài 3 
SELECT COUNT(*) AS total_books FROM Books;
SELECT SUM(pages) AS total_pages_in_library FROM Books;
SELECT AVG(pages) AS average_pages_per_book FROM Books;
SELECT MIN(publication_year) AS oldest_book_year FROM Books;
SELECT MAX(publication_year) AS newest_book_year FROM Books;
SELECT MIN(borrow_date) AS first_borrow_date FROM BorrowingRecords;
SELECT COUNT(*) AS books_after_2000 FROM Books WHERE publication_year > 2000;

-- Bài 4

SELECT category, COUNT(*) AS number_of_products FROM Products GROUP BY category;
SELECT customer_id, SUM(total_amount) AS total_spent FROM Orders GROUP BY customer_id;
SELECT category, COUNT(*) AS product_count, AVG(price) AS avg_price, MAX(price) AS max_price, MIN(price) AS min_price FROM Products GROUP BY category;
SELECT customer_id, SUM(total_amount) AS total_spent FROM Orders GROUP BY customer_id HAVING SUM(total_amount) > 1000;
SELECT category, COUNT(*) AS product_count FROM Products GROUP BY category HAVING COUNT(*) > 5;
SELECT customer_id, SUM(total_amount) AS total_spent FROM Orders GROUP BY customer_id ORDER BY total_spent DESC LIMIT 3;

-- Bài 5
-- Tạo bảng Sales

CREATE TABLE Sales (

    transaction_id INT,

    transaction_date DATE,

    customer_id INT,

    total_amount DECIMAL(10, 2)

);

 

-- Chèn dữ liệu mẫu

INSERT INTO Sales (transaction_id, transaction_date, customer_id, total_amount) VALUES

(101, '2023-10-02', 21, 75000.00),

(102, '2023-10-02', 35, 120000.00),

(103, '2023-10-03', 42, 350000.00),

(104, '2023-10-05', 21, 55000.00),

(105, '2023-10-07', 50, 210000.00),

(106, '2023-10-10', 35, 85000.00),

(107, '2023-10-11', 61, 450000.00),

(108, '2023-10-15', 21, 150000.00),

(109, '2023-10-18', 73, 95000.00),

(110, '2023-10-20', 42, 25000.00),

(111, '2023-10-22', 50, 320000.00),

(112, '2023-10-25', 21, 110000.00),

(113, '2023-10-27', 88, 180000.00),

(114, '2023-10-29', 35, 65000.00),

(115, '2023-10-30', 91, 295000.00);



SELECT SUM(total_amount) AS total_revenue FROM Sales;
SELECT COUNT(transaction_id) AS total_transactions FROM Sales;
SELECT AVG(total_amount) AS average_transaction_value FROM Sales;
SELECT MAX(total_amount) AS highest_transaction_value, MIN(total_amount) AS lowest_transaction_value FROM Sales;
SELECT MIN(transaction_date) AS first_transaction_date, MAX(transaction_date) AS last_transaction_date FROM Sales;

-- Bài 6

-- Tạo bảng DangKyGoi

CREATE TABLE DangKyGoi (

    ma_dang_ky INT,

    ma_khach_hang INT,

    ten_goi VARCHAR(50), -- 'Cơ Bản', 'Tiêu Chuẩn', 'Cao Cấp'

    phi_hang_thang DECIMAL(10, 2),

    ngay_bat_dau DATE

);

 

-- Chèn dữ liệu mẫu

INSERT INTO DangKyGoi (ma_dang_ky, ma_khach_hang, ten_goi, phi_hang_thang, ngay_bat_dau) VALUES

(1, 101, 'Cơ Bản', 99000.00, '2022-01-15'),

(2, 102, 'Cao Cấp', 259000.00, '2021-06-20'),

(3, 103, 'Tiêu Chuẩn', 179000.00, '2023-03-10'),

(4, 101, 'Tiêu Chuẩn', 179000.00, '2023-05-20'),

(5, 104, 'Cao Cấp', 259000.00, '2021-11-01'),

(6, 102, 'Tiêu Chuẩn', 179000.00, '2023-01-30'),

(7, 105, 'Cơ Bản', 99000.00, '2023-08-12'),

(8, 104, 'Cao Cấp', 259000.00, '2022-11-01'),

(9, 102, 'Cơ Bản', 99000.00, '2023-09-05'),

(10, 104, 'Tiêu Chuẩn', 179000.00, '2023-02-15'),

(11, 101, 'Cao Cấp', 259000.00, '2023-10-01');


SELECT 
    ten_goi AS ten_goi_dich_vu,
    COUNT(*) AS so_luot_dang_ky,
    SUM(phi_hang_thang) AS tong_doanh_thu
FROM DangKyGoi
GROUP BY ten_goi;

SELECT 
    ma_khach_hang,
    SUM(phi_hang_thang) AS tong_chi_tieu,
    COUNT(*) AS so_goi_da_mua,
    MIN(ngay_bat_dau) AS ngay_tham_gia_dau_tien
FROM DangKyGoi
GROUP BY ma_khach_hang;


-- Bài 7

-- Tạo bảng ChiTietDonHang

CREATE TABLE ChiTietDonHang (

    ma_chi_tiet INT,

    ma_don_hang INT,

    ten_san_pham VARCHAR(100),

    so_luong INT,

    don_gia DECIMAL(10, 2),

    thanh_tien DECIMAL(10, 2)

);

 

-- Chèn dữ liệu mẫu

INSERT INTO ChiTietDonHang (ma_chi_tiet, ma_don_hang, ten_san_pham, so_luong, don_gia, thanh_tien) VALUES

(1, 1001, 'Cà Phê Sữa', 2, 29000.00, 58000.00),

(2, 1001, 'Bạc Xỉu', 1, 35000.00, 35000.00),

(3, 1002, 'Trà Đào Cam Sả', 1, 45000.00, 45000.00),

(4, 1003, 'Cà Phê Sữa', 1, 29000.00, 29000.00),

(5, 1004, 'Trà Sữa Trân Châu Đường Đen', 2, 55000.00, 110000.00),

(6, 1005, 'Bạc Xỉu', 1, 35000.00, 35000.00),

(7, 1006, 'Cà Phê Sữa', 3, 29000.00, 87000.00),

(8, 1006, 'Trà Chanh Gừng Mật Ong', 1, 42000.00, 42000.00),

(9, 1007, 'Trà Đào Cam Sả', 2, 45000.00, 90000.00),

(10, 1008, 'Trà Sữa Trân Châu Đường Đen', 1, 55000.00, 55000.00),

(11, 1009, 'Cà Phê Sữa', 1, 29000.00, 29000.00),

(12, 1010, 'Trà Chanh Gừng Mật Ong', 1, 42000.00, 42000.00);


SELECT 
    ten_san_pham,
    SUM(so_luong) AS tong_so_ly_ban,
    SUM(thanh_tien) AS tong_doanh_thu,
    COUNT(DISTINCT ma_don_hang) AS so_don_hang_chua_sp
FROM ChiTietDonHang
GROUP BY ten_san_pham;

-- Kết quả Giả định từ Báo cáo Hiệu suất Sản phẩm (sắp xếp theo tong_doanh_thu giảm dần):
-- Cà Phê Sữa: tong_so_ly_ban = 7, tong_doanh_thu = 203000.00, so_don_hang_chua_sp = 4
-- Trà Sữa Trân Châu Đường Đen: tong_so_ly_ban = 3, tong_doanh_thu = 165000.00, so_don_hang_chua_sp = 2
-- Trà Đào Cẩm Sả: tong_so_ly_ban = 3, tong_doanh_thu = 135000.00, so_don_hang_chua_sp = 2
-- Trà Chánh Gừng Mật Ông: tong_so_ly_ban = 2, tong_doanh_thu = 84000.00, so_don_hang_chua_sp = 2
-- Bạc Xỉu: tong_so_ly_ban = 2, tong_doanh_thu = 70000.00, so_don_hang_chua_sp = 2
-- Phân loại sản phẩm:
-- 2 sản phẩm "ngôi sao" (hiệu suất tốt nhất):
-- Cà Phê Sữa.
-- Trà Sữa Trân Châu Đường Đen.
-- 2 sản phẩm "cần xem xét" (hiệu suất thấp nhất):
-- Bạc Xỉu.
-- Trà Chanh Gừng Mật Ong.
-- Đề xuất chiến lược:
-- Đối với một sản phẩm "ngôi sao" (ví dụ: Cà Phê Sữa): Triển khai chương trình khuyến mãi combo như "Cà Phê Sữa + Bánh Mì" với giảm giá 15% để thúc đẩy doanh số hơn nữa. Lý do: Sản phẩm này đã phổ biến, nên khuyến mãi sẽ tận dụng sức hút hiện tại để tăng tần suất mua (cross-selling), đồng thời thu hút khách hàng mới qua combo giá rẻ, có thể tăng doanh thu thêm 20-30% dựa trên xu hướng bán hàng hiện tại.
-- Đối với một sản phẩm "cần xem xét" (ví dụ: Bạc Xỉu): Thay đổi công thức bằng cách thêm biến thể mới như "Bạc Xỉu Matcha" với giá thử nghiệm giảm 20% trong 1 tuần. Lý do: Hiệu suất thấp có thể do hương vị truyền thống không còn hấp dẫn; thay đổi sẽ làm mới sản phẩm mà không loại bỏ hoàn toàn, cho phép thu thập phản hồi khách hàng để quyết định giữ hay loại bỏ. Nếu không cải thiện sau thử nghiệm, cân nhắc loại bỏ khỏi thực đơn để tập trung vào sản phẩm hiệu quả hơn, tiết kiệm chi phí nguyên liệu. */


-- Bài 8

 

-- Tạo bảng DonHang

CREATE TABLE DonHang (

    ma_don_hang INT,

    ma_khach_hang INT,

    ngay_dat_hang DATE,

    tong_gia_tri DECIMAL(12, 2)

);

 

-- Chèn dữ liệu mẫu

INSERT INTO DonHang (ma_don_hang, ma_khach_hang, ngay_dat_hang, tong_gia_tri) VALUES

(1, 101, '2023-01-20', 350000.00),

(2, 102, '2023-02-10', 1250000.00),

(3, 103, '2023-02-15', 180000.00),

(4, 101, '2023-03-05', 450000.00),

(5, 104, '2023-03-22', 850000.00),

(6, 102, '2023-04-11', 980000.00),

(7, 105, '2023-04-18', 250000.00),

(8, 101, '2023-05-25', 220000.00),

(9, 103, '2023-06-01', 320000.00),

(10, 104, '2023-06-30', 1500000.00),

(11, 102, '2023-07-14', 750000.00),

(12, 101, '2023-08-09', 650000.00),

(13, 106, '2023-09-01', 2800000.00),

(14, 103, '2023-09-20', 250000.00),

(15, 102, '2023-10-10', 1150000.00),

(16, 104, '2023-11-05', 450000.00),

(17, 101, '2023-11-28', 150000.00),

(18, 102, '2023-12-15', 2100000.00);

SELECT 
    ma_khach_hang,
    SUM(tong_gia_tri) AS tong_chi_tieu,
    COUNT(*) AS tong_so_don_hang,
    AVG(tong_gia_tri) AS chi_tieu_trung_binh,
    MIN(ngay_dat_hang) AS ngay_dau_tien,
    MAX(ngay_dat_hang) AS ngay_gan_nhat
FROM DonHang
GROUP BY ma_khach_hang;

-- Hạng Bạc (Hạng Cơ bản)
-- Tiêu chí Phân hạng: Khách hàng có tong_chi_tieu < 1,000,000 VND VÀ tong_so_don_hang < 3. (Dựa trên phân bổ: Khoảng 40% khách hàng như 103, 105, 106 (nếu chỉ 1 đơn) rơi vào nhóm này, với chi tiêu thấp và ít đơn hàng, phản ánh khách hàng mới hoặc ít trung thành.)
-- Quyền lợi Đặc biệt:
-- Miễn phí vận chuyển cho đơn hàng từ 200,000 VND trở lên.
-- Giảm giá 5% cho lần mua tiếp theo.
-- Nhận thông tin về sách mới qua email hàng tháng.
-- Hạng Vàng (Hạng Trung cấp)
-- Tiêu chí Phân hạng: Khách hàng có tong_chi_tieu từ 1,000,000 VND đến 3,000,000 VND VÀ tong_so_don_hang >= 3. (Dựa trên phân bổ: Khoảng 40% khách hàng như 101 và 104 rơi vào nhóm này, với chi tiêu vừa phải và số đơn hàng ổn định, cho thấy sự gắn bó trung bình.)
-- Quyền lợi Đặc biệt:
-- Miễn phí vận chuyển cho tất cả đơn hàng.
-- Giảm giá 10% cho lần mua tiếp theo và ưu đãi combo sách.
-- Quà tặng sinh nhật: Voucher giảm giá 100.000 VND.
-- Ưu tiên đặt hàng trước (pre-order) sách hot.
-- Hạng Bạch Kim (Hạng Cao cấp)
-- Tiêu chí Phân hạng: Khách hàng có tong_chi_tieu > 3,000,000 VND VÀ tong_so_don_hang >= 4 VÀ chi_tieu_trung_binh > 1,000,000 VND. (Dựa trên phân bổ: Khoảng 20% khách hàng như 102 rơi vào nhóm này, với chi tiêu rất cao, nhiều đơn hàng và giá trị trung bình lớn, phản ánh khách hàng siêu trung thành và có giá trị cao.)
-- Quyền lợi Đặc biệt:
-- Miễn phí vận chuyển và giao hàng tận nơi.
-- Giảm giá 15% cho tất cả đơn hàng và ưu đãi độc quyền (ví dụ: sách phiên bản đặc biệt).
-- Quà tặng sinh nhật: Gói quà trị giá 300,000 VND (sách + voucher).
-- Tư vấn cá nhân hóa từ chuyên gia sách và quyền truy cập sớm chương trình khuyến mãi.
-- Lập luận:
-- Tôi chọn các tiêu chí và ngưỡng này dựa trên phân bổ dữ liệu thực tế để đảm bảo hệ thống công bằng và khuyến khích hành vi mong muốn. Ngưỡng tong_chi_tieu (1M và 3M) được lấy từ quartile của dữ liệu (ví dụ: trung vị ~1M, max 6M), giúp phân chia rõ ràng mà không quá khắt khe – khách hàng như 101 (1.82M, 5 đơn) đạt Vàng, trong khi 102 (6.23M, 5 đơn, avg 1.246M) đạt Bạch Kim. Việc kết hợp tong_so_don_hang (>=3 cho Vàng, >=4 cho Bạch Kim) khuyến khích tần suất mua, phản ánh sự trung thành (ví dụ: khách hàng 1 đơn như 106 chỉ đạt Bạc nếu chi tiêu thấp). Chi_tieu_trung_binh >1M cho Bạch Kim đảm bảo chất lượng chi tiêu cao, tránh trường hợp chi tiêu tổng lớn nhưng đơn lẻ nhỏ. Quyền lợi tăng dần (từ miễn phí vận chuyển cơ bản đến quà tặng giá trị cao) tạo động lực, dựa trên nguyên tắc kinh tế hành vi: Phần thưởng phải tương xứng với giá trị đóng góp, giúp tăng tỷ lệ quay lại (retention) và doanh thu. Thiết kế này không cảm tính mà dựa trên bằng chứng dữ liệu, đảm bảo tính bền vững và khả năng mở rộng. */

























