-- GROUP BY hotel_id → nghĩa là:
-- gom nhiều dòng (nhiều phòng) của cùng 1 khách sạn thành 1 nhóm
-- MIN(price_per_night) → OK, vì là hàm tổng hợp → trả về 1 giá trị
-- room_name → không nằm trong GROUP BY và không phải aggregate
-- Trong mỗi nhóm (1 hotel), có thể có nhiều room_name khác nhau
-- Có nhiều room_name, nhưng bạn chỉ cho phép trả về 1 dòng → mâu thuẫn logic
SELECT hotel_id, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;