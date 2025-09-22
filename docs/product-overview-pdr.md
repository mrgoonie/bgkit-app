## **📄 Tài liệu Yêu cầu Phát triển Sản phẩm (PDR) \- BGKit Mobile**

### **1\. Tổng quan 🎯**

**BGKit** là một ứng dụng di động cho phép người dùng biến những ảnh chụp màn hình (screenshot) thô sơ trở nên chuyên nghiệp, đẹp mắt và sẵn sàng để chia sẻ lên mạng xã hội chỉ với vài thao tác. Ứng dụng giải quyết vấn đề các screenshot gốc thường lộn xộn, thiếu thẩm mỹ và không được tối ưu hóa về kích thước cho các nền tảng khác nhau.

* **Sản phẩm:** Ứng dụng chỉnh sửa ảnh chụp màn hình.  
* **Đối tượng mục tiêu:** Content Creators, Social Media Managers, Developers, Marketers, và bất kỳ ai thường xuyên chia sẻ screenshot.  
* **Vấn đề cần giải quyết:** Nâng cao chất lượng thẩm mỹ của ảnh chụp màn hình một cách nhanh chóng và hiệu quả.

### **2\. Mục tiêu 🏆**

* **Mục tiêu người dùng:**  
  * Nhanh chóng tạo ra một bức ảnh đẹp từ screenshot gốc.  
  * Dễ dàng tùy chỉnh các yếu tố như nền, bóng đổ, bo góc, và khoảng đệm.  
  * Xuất ảnh với các tỷ lệ khung hình được tối ưu sẵn cho các mạng xã hội phổ biến.  
* **Mục tiêu kinh doanh:**  
  * Cung cấp một phiên bản miễn phí với các tính năng cơ bản (có watermark) để thu hút người dùng.  
  * Tạo doanh thu thông qua In-App Purchase (mua một lần) để mở khóa các tính năng cao cấp (ví dụ: xóa watermark vĩnh viễn).  
  * Xây dựng một công cụ được yêu thích và đánh giá cao trên App Store.

### **3\. Đối tượng người dùng (User Personas) 🧑‍💻**

* **Linh, Social Media Manager:** Cần tạo ra hình ảnh nhất quán, chuyên nghiệp cho các bài đăng trên Facebook, Instagram, X (Twitter). Cô ấy đánh giá cao các mẫu kích thước có sẵn (presets) để tiết kiệm thời gian.  
* **An, Developer:** Thường chia sẻ các đoạn mã (code snippet) hoặc lỗi giao diện. Anh ấy muốn một công cụ đơn giản để làm nổi bật nội dung chính và che đi những phần không liên quan.  
* **Bảo, Blogger:** Cần những hình ảnh minh họa chất lượng cao cho bài viết của mình. Anh ấy muốn hình ảnh có tính thẩm mỹ, đồng bộ với phong cách blog.

### **4\. Tính năng (Features) ✨**

Đây là danh sách các tính năng được chia thành các nhóm (Epic) và câu chuyện người dùng (User Story).

#### **Epic 1: Nhập và Tải ảnh**

* **Story 1.1:** Người dùng có thể chọn một ảnh từ thư viện ảnh của thiết bị để bắt đầu chỉnh sửa.  
* **Story 1.2 (Nâng cao):** Người dùng có thể gửi một ảnh trực tiếp từ ứng dụng khác (như Thư viện ảnh) đến BGKit thông qua tính năng "Share Extension" của iOS.

#### **Epic 2: Giao diện Chỉnh sửa**

* **Story 2.1:** Người dùng có thể xem trước (preview) thay đổi của mình trong thời gian thực.  
* **Story 2.2:** Người dùng có thể điều chỉnh **khoảng đệm (Padding)** giữa screenshot và viền nền bằng thanh trượt.  
* **Story 2.3:** Người dùng có thể điều chỉnh độ **bo góc (Border Radius)** của cả screenshot và nền.  
* **Story 2.4:** Người dùng có thể điều chỉnh độ đậm và vị trí của **bóng đổ (Shadow)**.  
* **Story 2.5:** Người dùng có thể điều chỉnh **khoảng cách lề trong (Inset)** của screenshot.  
* **Story 2.6:** Người dùng có thể chọn từ một danh sách các màu nền (đơn sắc và gradient) có sẵn.  
* **Story 2.7:** Người dùng có thể thay đổi **tỷ lệ khung hình** theo các tỷ lệ tiêu chuẩn (1:1, 16:9, 4:3, v.v.).  
* **Story 2.8:** Người dùng có thể chọn tỷ lệ khung hình được tối ưu sẵn cho các mạng xã hội (Facebook Post, Instagram Story, YouTube Thumbnail, v.v.).

#### **Epic 3: Xuất và Chia sẻ**

* **Story 3.1:** Người dùng có thể **lưu (Save)** hình ảnh đã chỉnh sửa vào thư viện ảnh của thiết bị.  
* **Story 3.2:** Người dùng có thể **chia sẻ (Share)** hình ảnh trực tiếp lên các ứng dụng khác thông qua Share Sheet mặc định của hệ điều hành.

#### **Epic 4: Cài đặt và Monetization**

* **Story 4.1:** Người dùng (bản miễn phí) sẽ thấy một **watermark** "Screenshot by BGKit.com" trên ảnh xuất ra.  
* **Story 4.2:** Người dùng có thể tạm thời tắt watermark, nhưng nó sẽ được bật lại trong lần sử dụng tiếp theo.  
* **Story 4.3:** Ứng dụng sẽ hiển thị một pop-up mời người dùng **mua phiên bản trả phí** để xóa watermark vĩnh viễn và ủng hộ nhà phát triển.  
* **Story 4.4:** Tích hợp tính năng mua hàng trong ứng dụng (In-App Purchase).

### **5\. Yêu cầu phi chức năng (Non-Functional Requirements)**

* **Hiệu năng:** Giao diện phải mượt mà, các thanh trượt phải phản hồi ngay lập tức mà không có độ trễ.  
* **Tính khả dụng:** Giao diện phải trực quan, dễ sử dụng ngay cả với người không rành công nghệ.  
* **Tương thích:** Hoạt động tốt trên các phiên bản iOS và Android mới nhất.  
* **Bảo mật:** Không thu thập dữ liệu hình ảnh của người dùng. Mọi quá trình xử lý đều diễn ra trên thiết bị.

---

## Wireframes

* [Wireframe 1: Main app screen](./docs/wireframe-01-main-app.png)
* [Wireframe 2: Modals](./docs/wireframe-02-modals.png)

---

## App Assets

- [Background Library](./assets/images/backgrounds/)
- [Fonts](./assets/fonts/)
- [Icons](./assets/icons/)
- [Animations](./assets/animations/)

---

## **🛠️ Hướng dẫn Phát triển Ứng dụng bằng Flutter (Từng bước)**

Đây là lộ trình để xây dựng ứng dụng BGKit với Flutter.

### **Bước 0: Chuẩn bị và Thiết lập Dự án**

1. **Cài đặt Flutter:** Đảm bảo bạn đã có môi trường phát triển Flutter hoạt động.  
2. **Tạo dự án mới:** flutter create BGKit\_clone  
3. **Chọn State Management:** Lựa chọn một giải pháp quản lý trạng thái. **Riverpod** hoặc **BLoC** là những lựa chọn tốt, giúp quản lý trạng thái của các thanh trượt, màu sắc, ảnh đang chọn.  
4. **Cài đặt các thư viện cần thiết (pubspec.yaml):**  
   * image\_picker: Để chọn ảnh từ thư viện.  
   * screenshot: "Chìa khóa" để chụp lại một Widget thành file ảnh.  
   * share\_plus: Để chia sẻ file ảnh.  
   * path\_provider: Lấy đường dẫn thư mục tạm để lưu ảnh.  
   * image\_gallery\_saver: Lưu ảnh vào thư viện của máy.  
   * in\_app\_purchase: Xử lý việc mua hàng trong ứng dụng.  
   * flutter\_riverpod (hoặc flutter\_bloc): Để quản lý trạng thái.

### **Bước 1: Xây dựng Giao diện Người dùng (UI) Cơ bản**

1. **Tạo màn hình chính (HomeScreen):**  
   * Sử dụng Scaffold làm cấu trúc cơ bản.  
   * Phần body sẽ là khu vực hiển thị ảnh (canvas).  
   * Phần dưới cùng sẽ là khu vực chứa các công cụ điều khiển.  
2. **Xây dựng Canvas Hiển thị:**  
   * Đây không phải là một canvas vẽ thực sự, mà là một **Widget** được sắp xếp khéo léo.  
   * Sử dụng Center \> Screenshot (từ package screenshot) \> Container (đây là lớp nền).  
   * Bên trong Container nền, sử dụng Padding \> ClipRRect \> Image.  
     * **Screenshot**: Widget cha để chụp lại toàn bộ nội dung bên trong nó.  
     * **Container (nền):** Dùng BoxDecoration để tùy chỉnh màu nền (color/gradient), bo góc (borderRadius), và bóng đổ (boxShadow).  
     * **Padding**: Giá trị padding sẽ được điều khiển bởi thanh trượt.  
     * **ClipRRect**: Dùng để bo góc cho ảnh chụp màn hình, đồng bộ với bo góc của nền.  
     * **Image**: Hiển thị ảnh mà người dùng đã chọn.

### **Bước 2: Tích hợp Chức năng Chọn ảnh**

1. Trong HomeScreen, thêm một nút "Chọn ảnh".  
2. Sử dụng image\_picker để mở thư viện ảnh khi nhấn nút.  
3. Lưu ảnh được chọn vào state (sử dụng Riverpod/BLoC).  
4. Khi state có ảnh mới, cập nhật Image widget trên canvas để hiển thị nó.

### **Bước 3: Kết nối các Thanh điều khiển (Sliders & Buttons)**

1. **Tạo các State:** Trong State Notifier/BLoC, tạo các biến để lưu giá trị của padding, borderRadius, shadow, inset, màu nền, tỷ lệ khung hình.  
2. **Tạo các Widget Điều khiển:**  
   * Sử dụng Slider cho Padding, Border Radius, Shadow.  
   * Trong hàm onChanged của mỗi Slider, gọi phương thức trong State Notifier/BLoC để cập nhật giá trị tương ứng.  
   * Giao diện Canvas sẽ tự động rebuild và hiển thị thay đổi vì nó đang "lắng nghe" các state này.  
3. **Bảng màu:** Tạo một ListView.builder với scrollDirection là Axis.horizontal để hiển thị các lựa chọn màu sắc. Khi người dùng nhấn vào một màu, cập nhật state màu nền.  
4. **Tỷ lệ khung hình:** Dùng AspectRatio widget để bọc ngoài Canvas. Khi người dùng chọn một tỷ lệ mới, cập nhật giá trị trong AspectRatio.

### **Bước 4: Logic Lưu và Chia sẻ ảnh**

1. Tạo một ScreenshotController.  
2. Khi người dùng nhấn nút **"Lưu"**:  
   * Gọi screenshotController.capture(). Phương thức này sẽ trả về một Uint8List (dữ liệu byte của ảnh).  
   * Sử dụng ImageGallerySaver.saveImage(capturedImage) để lưu dữ liệu byte này vào thư viện ảnh.  
3. Khi người dùng nhấn nút **"Chia sẻ"**:  
   * Cũng gọi screenshotController.capture() để lấy Uint8List.  
   * Sử dụng path\_provider để tạo một file tạm thời trong bộ nhớ cache.  
   * Ghi Uint8List vào file tạm này.  
   * Gọi Share.shareXFiles(\[XFile(filePath)\]) để mở Share Sheet của hệ điều hành với file ảnh đó.

### **Bước 5: Thêm Watermark và Monetization**

1. **Watermark:**  
   * Trong widget Canvas, sử dụng Stack để đặt một Text widget ("Screenshot by BGKit.com") ở góc dưới cùng, bên trên lớp nền.  
   * Sử dụng một biến state isWatermarkVisible để quyết định có hiển thị Text này hay không.  
2. **In-App Purchase (IAP):**  
   * Sử dụng package in\_app\_purchase để thiết lập sản phẩm trên App Store Connect / Google Play Console.  
   * Tạo một nút "Mua bản Pro". Khi nhấn vào, gọi hàm mua hàng từ package.  
   * Lưu trạng thái "đã mua" của người dùng vào bộ nhớ cục bộ (ví dụ: shared\_preferences).  
   * Khi ứng dụng khởi động, kiểm tra trạng thái này. Nếu người dùng đã mua, isWatermarkVisible sẽ luôn là false.

### **Bước 6: Tích hợp Share Extension (Nâng cao)**

Đây là phần phức tạp nhất vì nó yêu cầu code native.

1. **Trong Xcode (cho iOS):**  
   * Tạo một "Share Extension" target mới cho dự án của bạn.  
   * Phần code native của extension này sẽ nhận dữ liệu ảnh được chia sẻ.  
   * Bạn cần lưu ảnh này vào một không gian lưu trữ chung mà cả extension và ứng dụng chính đều có thể truy cập (sử dụng "App Groups").  
2. **Kết nối với Flutter:**  
   * Sử dụng một package như receive\_sharing\_intent hoặc MethodChannel để Flutter có thể "lắng nghe" khi có ảnh mới được chia sẻ vào App Group.  
   * Khi Flutter nhận được tín hiệu, nó sẽ đọc file ảnh từ không gian chung và tự động mở màn hình chỉnh sửa với ảnh đó.

Bằng cách đi theo các bước trên, bạn có thể tái tạo lại hoàn toàn các chức năng cốt lõi của ứng dụng BGKit bằng Flutter. Chúc bạn thành công\!