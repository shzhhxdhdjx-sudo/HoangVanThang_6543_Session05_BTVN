-- Để rẽ nhánh logic ngay trong SELECT và tạo cột ảo Xep_Hang, dùng từ khóa CASE WHEN ... THEN ... ELSE ... END.
-- Xử lý bẫy dữ liệu (NULL) : So sánh như total_orders < 100 → không đúng (vì NULL không so sánh được)
-- Cách xử lý an toàn : COALESCE(total_orders, 0)
-- Code hoàn chỉnh

SELECT 
    name AS Ten_Khach_Hang,
    CASE
        WHEN COALESCE(total_orders, 0) > 500 THEN 'Kim Cương'
        WHEN COALESCE(total_orders, 0) >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;