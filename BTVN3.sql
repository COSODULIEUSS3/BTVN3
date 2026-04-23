-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
use store
drop table customers;
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,  -- Ngày mua hàng cuối cùng
    Status VARCHAR(20),     -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Dữ liệu mẫu với các "Bẫy dữ liệu"
-- Lưu ý: Trong MySQL không cần tiền tố N' trước các chuỗi tiếng Việt
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'),  -- Khách tiềm năng (hơn 6 tháng)
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),    -- Mới mua (loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),                 -- Lỗi: Không có Email
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),   -- Lỗi: Tài khoản bị khóa
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');    -- Lỗi: Sai thành phố

-- Để xử lý bài toán này, đầu ra của chúng ta chỉ cần tập trung trích xuất hai cột FullName và Email từ đầu vào là bảng CUSTOMERS. Cần tuyệt đối tránh sử dụng lệnh SELECT * vì việc gọi toàn bộ các cột trên hàng triệu bản ghi sẽ gây lãng phí tài nguyên máy chủ, tắc nghẽn băng thông và có nguy cơ làm sập hệ thống gửi thư tự động do phải gánh lượng lớn dữ liệu rác. Giải pháp tối ưu là thiết kế mệnh đề WHERE để rây lọc qua 4 điều kiện cốt lõi: chỉ lấy khách hàng ở khu vực Hà Nội (City = 'Hà Nội'), có thời gian mua hàng cuối cùng trước thời điểm quy định (LastPurchaseDate < '2026-04-01'), đồng thời chặn đứng các bẫy lỗi bằng cách yêu cầu bắt buộc phải có thông tin liên lạc (Email IS NOT NULL) và tài khoản vẫn đang hoạt động bình thường (Status = 'Active').
select * from store.customers;
select fullname,email from store.customers where city = 'Hà Nội' and email is not null and LastPurchaseDate < '2026-04-01';
