USE cntt8_session6;
/*
SELECT room_id, room_name
FROM Rooms
WHERE room_id NOT IN (SELECT room_id FROM Bookings)

nếu trong Bookings tồn tại room_id = NULL
thì truy vấn có thể trả về 0
trong SQL, NULL không cho kết quả TRUE FALSE mà là UNKNOWN
nên tất cả dòng đều bị loại
Cách tối ưu : LEFT JOIN 
*/

SELECT r.room_id, r.room_name
FROM Rooms r left join Bookings b ON r.room_id = b.room_id
WHERE b.booking_id is null;