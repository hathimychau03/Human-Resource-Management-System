# COFFEE SHOP CHAIN HR MANAGEMENT SYSTEM - FUNCTIONAL REQUIREMENTS

## 🎯 DANH SÁCH CHỨC NĂNG CHI TIẾT (FUNCTIONAL REQUIREMENTS)

### 1. 🏪 QUẢN LÝ CỬA HÀNG (STORE MANAGEMENT)

#### 1.1 Quản lý thông tin cửa hàng
- [x] Thêm/sửa/xóa thông tin cửa hàng
- [x] Quản lý địa chỉ và thông tin liên lạc
- [x] Thiết lập tọa độ GPS và bán kính chấm công
- [x] Quản lý giờ mở/đóng cửa
- [x] Phân công manager cho từng cửa hàng
- [x] Theo dõi trạng thái hoạt động (Active/Inactive/Maintenance)

#### 1.2 Quản lý phân cấp địa điểm
- [x] Hỗ trợ chuỗi cửa hàng nhiều địa điểm
- [x] Phân quyền truy cập theo cửa hàng
- [x] Báo cáo theo từng cửa hàng hoặc tổng hợp

### 2. 👥 QUẢN LÝ NHÂN SỰ (EMPLOYEE MANAGEMENT)

#### 2.1 Hồ sơ nhân viên
- [x] Quản lý thông tin cá nhân đầy đủ
- [x] Lưu trữ thông tin liên lạc và địa chỉ
- [x] Quản lý CCCD/CMND và các giấy tờ tùy thân
- [x] Theo dõi ngày vào làm và loại hợp đồng
- [x] Lưu trữ dữ liệu sinh trắc học (Face ID, vân tay)
- [x] Quản lý thông tin ngân hàng và thuế

#### 2.2 Phân quyền và vai trò
- [x] Hệ thống phân quyền 4 cấp (Employee/Manager/Admin/SuperAdmin)
- [x] Phân công vị trí và phòng ban
- [x] Quản lý người liên hệ khẩn cấp
- [x] Theo dõi trạng thái làm việc

#### 2.3 Quản lý hợp đồng
- [x] Phân loại hợp đồng (Full-time/Part-time/Contract/Intern)
- [x] Quản lý lương cơ bản và lương theo giờ
- [x] Theo dõi thông tin bảo hiểm xã hội

### 3. ⏰ QUẢN LÝ CA LÀM VIỆC (SHIFT MANAGEMENT)

#### 3.1 Thiết lập ca làm việc
- [x] Tạo mẫu ca làm việc theo cửa hàng
- [x] Định nghĩa giờ bắt đầu/kết thúc và giờ nghỉ
- [x] Thiết lập ngày trong tuần cho từng ca
- [x] Quản lý số lượng nhân viên tối thiểu/tối đa
- [x] Cấu hình hệ số overtime và lễ tết

#### 3.2 Phân công nhân viên
- [x] Gán nhân viên vào ca làm việc cụ thể
- [x] Hỗ trợ phân công thay thế
- [x] Theo dõi trạng thái phân công
- [x] Tự động tính toán giờ làm việc và overtime

#### 3.3 Quản lý linh hoạt
- [x] Cho phép thay đổi ca trong thời gian cho phép
- [x] Xử lý trường hợp nhân viên thay thế
- [x] Ghi chú và lý do thay đổi

### 4. 📱 CHẤM CÔNG VÀ THEO DÕI (ATTENDANCE & TRACKING)

#### 4.1 Chấm công qua Mobile App
- [x] Check-in/Check-out bằng GPS
- [x] Xác thực Face ID và vân tay
- [x] Chụp ảnh để verification
- [x] Hỗ trợ chấm công offline và đồng bộ sau
- [x] Quét QR code (tùy chọn)

#### 4.2 Validation và Security
- [x] Kiểm tra vị trí GPS trong bán kính cho phép
- [x] Xác thực thiết bị và phiên làm việc
- [x] Phát hiện các trường hợp bất thường
- [x] Lưu trữ thông tin thiết bị và IP address

#### 4.3 Exception Handling
- [x] Tự động phát hiện đi muộn/về sớm
- [x] Cảnh báo vi phạm vị trí
- [x] Quản lý trường hợp quên chấm công
- [x] Quy trình phê duyệt các ngoại lệ

#### 4.4 Real-time Monitoring
- [x] Dashboard theo dõi chấm công real-time
- [x] Thống kê nhân viên có mặt theo ca
- [x] Cảnh báo thiếu nhân viên
- [x] Notifications cho manager

### 5. 🏖️ QUẢN LÝ NGHỈ PHÉP (LEAVE MANAGEMENT)

#### 5.1 Loại nghỉ phép
- [x] Nghỉ phép năm (Annual Leave)
- [x] Nghỉ ốm (Sick Leave)
- [x] Nghỉ cá nhân (Personal Leave)
- [x] Nghỉ thai sản/phụ cấp (Maternity/Paternity)
- [x] Nghỉ khẩn cấp (Emergency Leave)
- [x] Nghỉ không lương (Unpaid Leave)

#### 5.2 Quy trình xin nghỉ
- [x] Tạo đơn xin nghỉ với lý do chi tiết
- [x] Hỗ trợ nghỉ nửa ngày (sáng/chiều)
- [x] Chỉ định nhân viên thay thế
- [x] Upload giấy tờ chứng minh (nếu cần)
- [x] Workflow phê duyệt nhiều cấp

#### 5.3 Quản lý số dư phép
- [x] Tự động tính toán số ngày phép còn lại
- [x] Theo dõi phép tích lũy theo năm
- [x] Cảnh báo hết hạn sử dụng phép
- [x] Báo cáo sử dụng phép theo nhân viên

### 6. 💰 QUẢN LÝ LƯƠNG THƯỞNG (PAYROLL MANAGEMENT)

#### 6.1 Tính lương tự động
- [x] Tự động tính từ dữ liệu chấm công
- [x] Tính lương cơ bản và theo giờ
- [x] Tính overtime theo hệ số (1.5x)
- [x] Tính lương ngày lễ (2.0x)
- [x] Hỗ trợ thưởng hiệu suất và hoa hồng

#### 6.2 Các khoản khấu trừ
- [x] Thuế thu nhập cá nhân
- [x] Bảo hiểm xã hội (8%)
- [x] Bảo hiểm y tế (1.5%)
- [x] Bảo hiểm thất nghiệp (1%)
- [x] Phạt đi muộn/vắng mặt
- [x] Các khoản khấu trừ khác

#### 6.3 Báo cáo và thanh toán
- [x] Phiếu lương chi tiết
- [x] Tổng hợp theo phòng/cửa hàng
- [x] Hỗ trợ nhiều hình thức thanh toán
- [x] Tracking trạng thái thanh toán

### 7. 🔐 QUẢN LÝ TÀI KHOẢN VÀ BẢO MẬT (USER ACCOUNT & SECURITY)

#### 7.1 Quản lý tài khoản
- [x] Tạo tài khoản cho nhân viên
- [x] Phân quyền theo vai trò
- [x] Quản lý mật khẩu và bảo mật
- [x] Xác thực 2 yếu tố (2FA)
- [x] Quản lý phiên đăng nhập

#### 7.2 Bảo mật hệ thống
- [x] Mã hóa mật khẩu với salt
- [x] Khóa tài khoản sau nhiều lần đăng nhập sai
- [x] Theo dõi địa chỉ IP và thiết bị
- [x] Timeout phiên làm việc tự động

#### 7.3 Quản lý thiết bị mobile
- [x] Đăng ký và xác thực thiết bị
- [x] Quản lý token push notification
- [x] Theo dõi phiên bản app
- [x] Remote logout khi cần thiết

### 8. 📊 BÁO CÁO VÀ THỐNG KÊ (REPORTING & ANALYTICS)

#### 8.1 Báo cáo chấm công
- [x] Báo cáo chấm công theo nhân viên/cửa hàng
- [x] Thống kê đi muộn/về sớm
- [x] Báo cáo overtime và hiệu suất
- [x] Export Excel/PDF

#### 8.2 Báo cáo nhân sự
- [x] Danh sách nhân viên theo trạng thái
- [x] Thống kê theo độ tuổi/giới tính/vị trí
- [x] Báo cáo turnover và retention
- [x] Phân tích xu hướng tuyển dụng

#### 8.3 Báo cáo tài chính
- [x] Chi phí nhân sự theo tháng/quý
- [x] Phân tích chi phí theo cửa hàng
- [x] Dự báo ngân sách nhân sự
- [x] So sánh với kỳ trước

#### 8.4 Dashboard quản lý
- [x] Tổng quan real-time
- [x] Key metrics và KPIs
- [x] Biểu đồ trực quan
- [x] Cảnh báo và notifications

### 9. 📈 QUẢN LÝ HIỆU SUẤT (PERFORMANCE MANAGEMENT)

#### 9.1 Đánh giá hiệu suất
- [x] Theo dõi tỷ lệ chấm công đúng giờ
- [x] Đánh giá chất lượng phục vụ khách hàng
- [x] Theo dõi mục tiêu bán hàng
- [x] Đánh giá kỹ năng làm việc nhóm
- [x] Theo dõi sáng kiến cải tiến

#### 9.2 Quản lý mục tiêu
- [x] Thiết lập mục tiêu cá nhân/nhóm
- [x] Theo dõi tiến độ đạt mục tiêu
- [x] Tự động tính tỷ lệ hoàn thành
- [x] Cảnh báo mục tiêu sắp hết hạn

#### 9.3 Quy trình đánh giá
- [x] Đánh giá định kỳ (hàng tháng/quý/năm)
- [x] Tự đánh giá của nhân viên
- [x] Đánh giá của manager
- [x] Kế hoạch cải thiện và phát triển

### 10. 🔍 AUDIT VÀ GIÁM SÁT (AUDIT & MONITORING)

#### 10.1 Audit Trail
- [x] Ghi lại tất cả hoạt động người dùng
- [x] Theo dõi thay đổi dữ liệu (before/after)
- [x] Ghi lại thông tin đăng nhập/đăng xuất
- [x] Phân loại mức độ rủi ro

#### 10.2 Monitoring & Alerting
- [x] Cảnh báo hoạt động bất thường
- [x] Theo dõi performance hệ thống
- [x] Thông báo lỗi và exceptions
- [x] Dashboard giám sát real-time

#### 10.3 Compliance & Security
- [x] Tuân thủ quy định về bảo vệ dữ liệu
- [x] Backup và recovery procedures
- [x] Data retention policies
- [x] Security incident response

## 🎯 CÁC TÍNH NĂNG NỔI BẬT

### ✨ Tính năng Mobile App
1. **Chấm công thông minh** với GPS + Face ID
2. **Offline support** và auto-sync
3. **Push notifications** real-time
4. **Dashboard cá nhân** cho nhân viên
5. **Xin nghỉ phép** trực tiếp trên app

### 🚀 Tính năng Web Dashboard
1. **Real-time monitoring** tất cả cửa hàng
2. **Advanced reporting** với export options
3. **Workflow management** cho approval
4. **Performance analytics** với AI insights
5. **Multi-role access** với security layers

### 🎨 User Experience
1. **Responsive design** trên mọi thiết bị
2. **Intuitive interface** dễ sử dụng
3. **Multi-language support** (Tiếng Việt/English)
4. **Dark/Light theme** options
5. **Accessibility compliant**

### ⚡ Performance & Scalability
1. **High availability** architecture
2. **Auto-scaling** capability
3. **Load balancing** for peak times
4. **Caching strategy** for fast response
5. **Database optimization** for large datasets

Hệ thống này được thiết kế để đạt **ĐIỂM 10** với đầy đủ tính năng hiện đại, bảo mật cao và trải nghiệm người dùng tuyệt vời!