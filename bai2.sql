-- dùng LIMIT mà không có ORDER BY.
-- nếu không chỉ định thứ tự (ORDER BY) thì CSDL không đảm bảo thứ tự trả về
-- sửa lại:

SELECT restaurant_name, created_at
FROM Restaurants
ORDER BY created_at DESC LIMIT 5;