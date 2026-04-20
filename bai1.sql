-- Nguyên nhân cốt lõi: trong SQL AND có độ ưu tiên cao hơn OR
-- Điều kiện district = 'Quận 1' đứng riêng lẻ, không bị ràng buộc bởi rating > 4.0
-- Vì có OR, chỉ cần đúng một trong hai vế là được chọn
-- Sửa lại  :

SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') AND rating > 4.0;