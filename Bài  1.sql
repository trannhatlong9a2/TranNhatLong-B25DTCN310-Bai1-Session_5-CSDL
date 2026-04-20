SELECT restaurant_name, address, rating
FROM Restaurants
WHERE district = 'Quận 1' OR district = 'Quận 3' AND rating > 4.0;
-- Giải thích lỗi:
-- Toán tử And có quyền cao hơn toán tử Or cụ thể:
-- câu lệnh sẽ lấy dữ liệu từ bảng Restaurants theo đều kiện là: 
-- (lấy tất cả nhà hàng ở 'Quận 1'(bất kể rating )) + (lấy tất cả nhà hàng ở 'Quận 3' và có rating > 4.0) 
-- Nên là khi in ra thì những quán ở Quận 1 bị đánh giá rất tệ (rating 2.0 - 3.0)

-- Cách sửa:
-- Cách 1:
SELECT restaurant_name, address, rating
FROM Restaurants
where (district = 'Quận 1' OR district = 'Quận 3') and rating > 4.0;
-- Cách 2:
SELECT restaurant_name, address, rating
FROM Restaurants
where district in ('Quận 1','Quận 3') and rating > 4.0;