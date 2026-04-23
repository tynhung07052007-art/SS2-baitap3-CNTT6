SELECT FullName, Email
FROM CUSTOMERS
WHERE City = 'Hà Nội'
  AND LastPurchaseDate < '2025-10-01'   
  AND Email IS NOT NULL             
  AND Status = 'Active';    
-- Input: Bảng CUSTOMERS chứa hàng triệu bản ghi với nhiều cột (FullName, Email, City, LastPurchaseDate, Status, …).
-- Output: Chỉ cần Tên khách hàng (FullName) và Email để phục vụ hệ thống gửi mail tự động.
-- Nếu dùng SELECT *,
-- hệ thống sẽ phải tải toàn bộ hàng chục cột cho hàng triệu bản ghi.
-- Điều này gây nghẽn cổ chai: tốn băng thông, bộ nhớ, và làm chậm hệ thống gửi mail vốn chỉ cần 2 cột
-- Chỉ lấy đúng 2 cột cần thiết (FullName, Email).
-- Điều kiện lọc đảm bảo loại bỏ các “bẫy dữ liệu”: khách hàng không có email hoặc tài khoản bị khóa.
-- Kết quả trả về chính xác danh sách khách hàng ở Hà Nội, đã không mua hàng hơn 6 tháng, đủ điều kiện để gửi mail kích cầu