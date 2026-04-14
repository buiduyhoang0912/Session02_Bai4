/*
Phân tích: Em thấy vấn đề là kiểu INT làm mất số 0 ở đầu, mà số điện thoại thì bắt buộc phải có số 0 mới gọi được. Với 2 triệu khách hàng, nếu mình sửa không khéo thì trang web bị "treo" luôn không ai vào được.
Đề xuất:
Cách 1: Dùng lệnh MODIFY để đổi trực tiếp. Cách này em thấy nhanh nhất, chỉ cần viết 1 dòng là xong.
Cách 2: Tạo thêm một cột "so_dien_thoai_moi", copy dữ liệu qua rồi xóa cột cũ đi. Cách này an toàn hơn nhưng tốn bộ nhớ lắm vì bảng này quá lớn.
So sánh:
MODIFY: Nhanh, gọn nhưng dễ làm lag máy chủ vì phải quét 2 triệu dòng cùng lúc.
Tạo cột tạm: An toàn, không sợ mất dữ liệu nhưng làm rất lâu và tốn ổ cứng.
Lựa chọn: chọn dùng MODIFY vì hiện nay các phần mềm như MySQL đời mới đã xử lý việc này khá nhanh rồi, tiện cho việc bảo trì.
*/
-- So sánh 
-- MODIFY trực tiếp: Làm cực nhanh bằng 1 lệnh nhưng dễ gây treo bảng tạm thời.
-- Tạo cột tạm: Rất an toàn nhưng quy trình dài dòng và tốn dung lượng máy chủ.

alter table nguoi_dung
modify so_dien_thoai varchar(15);