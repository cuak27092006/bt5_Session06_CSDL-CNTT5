/*Bẫy dữ liệu logic (NOT IN vs NULL)

NOT IN sai khi có NULL vì so sánh với NULL trả về UNKNOWN, làm điều kiện không còn TRUE ⇒ truy vấn trả về rỗng.
Thiết kế giải pháp an toàn
Sửa NOT IN
WHERE room_id NOT IN (
    SELECT room_id 
    FROM Bookings
    WHERE room_id IS NOT NULL
)
*/
USE sesion06;
CREATE TABLE HotelRooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE RoomBookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT
);


INSERT INTO HotelRooms (room_id, room_name) VALUES
(1, 'Phòng VIP'),
(2, 'Phòng Deluxe'),
(3, 'Phòng Standard'),
(4, 'Phòng View Biển'),
(5, 'Phòng Giá Rẻ');

INSERT INTO RoomBookings (room_id) VALUES
(1),
(2),
(3),
(4);
SELECT 
    r.room_id,
    r.room_name
FROM HotelRooms r
LEFT JOIN RoomBookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;