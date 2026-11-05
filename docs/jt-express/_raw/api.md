Để gọi các API của J&T Express , bạn cần thực hiện mã hóa bảo mật cho 2 tham số quan trọng: password (nằm trong nội dung body) và digest (nằm trong HTTP Header).
1.	Chuẩn bị thông tin (Credentials)
Trước khi bắt đầu, đảm bảo bạn đã được J&T cung cấp các thông tin sau:
•	CustomerCode: Mã khách hàng (customerCode: 084LC02438)
•	Mật khẩu gốc: Mật khẩu dạng plain-text (key: KGC6jju1)
•	apiAccount: Mã tài khoản ứng dụng API (VD: 669375073659916329)
•	privateKey: Khóa bí mật API (VD: 6e93e0d4344e47f0a4af7e4e75af955e)

________________________________________
2.	Mã hóa mật khẩu nghiệp vụ (password)
Thuộc tính password là một trường bắt buộc nằm bên trong chuỗi JSON bizContent của bạn. Chỉ cần mã hoá mật khẩu trong lần đầu
•	Công thức: MD5(Mật khẩu gốc + Chuỗi "jadada369t3") -> Chuyển thành 32 ký tự IN HOA.
•	Ví dụ:
o	Mật khẩu gốc (Đây là mật khẩu được cung cấp bởi Sale): KGC6jju1
o	Chuỗi cần băm: KGC6jju1jadada369t3
o	Kết quả sau MD5 (In hoa): 4AE2DBF6527EA7C49C59EFF24F6FEA71
________________________________________
3.	Thông tin cho môi trường demo
Sử dụng bộ thông tin này để test trực tiếp mà không cần cấu hình thêm:
•	CustomerCode: 084LC02438
•	password (Đã mã hóa): 5BD33CC1C840969CD7760DE7339F5A78 (Điền trực tiếp vào body JSON)
•	apiAccount: 669375073659916329 (Điền vào Header)
•	privateKey: 6e93e0d4344e47f0a4af7e4e75af955e (Dùng để mã hóa Header digest)
________________________________________
4.	Mã hóa chữ ký điện tử (digest)
Thuộc tính digest được đặt trong HTTP Headers để xác thực toàn bộ Request. Nó được tính toán dựa trên chuỗi JSON nghiệp vụ (bizContent) và privateKey.
•	Công thức: Base64( MD5_Binary( Chuỗi JSON bizContent + privateKey ) )
•	Lưu ý cực kỳ quan trọng: Bước MD5 phải trả về mảng byte (raw binary) chứ không phải chuỗi Hex thông thường, sau đó mới đem mảng byte này đi mã hóa Base64. (Đây là nguyên nhân gây lỗi phổ biến nhất).
________________________________________
5.	Code Sample
Dưới đây là các đoạn code mẫu để tạo ra password và digest giúp bạn dễ dàng copy & paste vào project của mình.
PHP
<?php
// 1. Thông tin cấu hình$rawPassword = "KGC6jju1";
$privateKey = "6e93e0d4344e47f0a4af7e4e75af955e";

// 2. Tạo password (Cho vào body JSON)$fixedString = "jadada369t3";
$encryptedPassword = strtoupper(md5($rawPassword . $fixedString));

// Khởi tạo payload JSON (bizContent)$bizContentArr = [
    "customerCode" => "084LC02438",
    "password" => $encryptedPassword,
    "weight" => 0.5,
    // ... các tham số khác
];
// Đảm bảo JSON không bị encode lỗi unicode$bizContent = json_encode($bizContentArr, JSON_UNESCAPED_UNICODE); 

// 3. Tạo digest (Cho vào Header)
// Lưu ý: tham số 'true' trong hàm md5() giúp trả về chuỗi binary raw$md5Raw = md5($bizContent . $privateKey, true);
$digest = base64_encode($md5Raw);

echo "Password trong Body: " . $encryptedPassword . "\n";
echo "Digest trong Header: " . $digest . "\n";
?>
Node.js
const crypto = require('crypto');

// 1. Thông tin cấu hình Demo
const privateKey = "6e93e0d4344e47f0a4af7e4e75af955e";

// 2. Khởi tạo payload JSON (bizContent) với password đã lấy từ J&T Open Platform
const bizContentObj = {
    customerCode: "084LC02438",
    password: "5BD33CC1C840969CD7760DE7339F5A78", // Mật khẩu đã mã hóa sẵn
    weight: 0.5
    // ... các tham số khác tùy API
};
const bizContent = JSON.stringify(bizContentObj);

// 3. Tạo digest (Cho vào Header)
// Base64( MD5_Binary( bizContent + privateKey ) )
const digest = crypto.createHash('md5')
                     .update(bizContent + privateKey, 'utf8')
                     .digest() // Trả về raw buffer
                     .toString('base64'); // Encode base64

console.log("Chuỗi bizContent (Cho vào body form-data):", bizContent);
console.log("Chữ ký digest (Cho vào Header):", digest);
Python
import hashlib
import base64
import json

# 1. Thông tin cấu hình
# Khởi tạo payload JSON (bizContent)
biz_content_dict = {
    "customerCode": "084LC02438",
    "password": encrypted_password,
    "weight": 0.5# ... các tham số khác
}
# separators=(',', ':') để loại bỏ khoảng trắng thừa như chuẩn của J&T
biz_content = json.dumps(biz_content_dict, ensure_ascii=False, separators=(',', ':'))

# 3. Tạo digest (Cho vào Header)
# Lấy .digest() để trả về dạng byte thay vì hexdigest()
md5_raw = hashlib.md5((biz_content + private_key).encode('utf-8')).digest()
digest = base64.b64encode(md5_raw).decode('utf-8')

print("Password trong Body:", encrypted_password)
print("Digest trong Header:", digest)
________________________________________
6.	Postman Test API
Bước 1: Truy cập workspace
Truy cập vào https://www.postman.com/tranvohoanghuydev-8320578/workspace/open-api-j-t-express
Bước 2: Fork Collection về tài khoản của bạn
A. Tạo fork
 
B. Đặt tên fork collection > chọn Environments là Demo Environment > Nhấn fork
 
Bước 3: Thao tác gửi Request
Sau khi đã đưa Collection về Workspace của mình, bạn đã sẵn sàng để test:
1.	Mở Collection, chọn một API bất kỳ (Ví dụ: 1. Tạo đơn).
2.	Nhìn sang khung bên phải, chọn tab Body (dữ liệu đang được set sẵn ở định dạng x-www-form-urlencoded).
3.	Tìm đến Key bizContent. Tại phần Value, bạn có thể tự do thay đổi các giá trị JSON theo ý muốn (ví dụ: sửa cân nặng weight, địa chỉ sender, receiver...).
1.	Lưu ý: Tài khoản Demo (customerCode) và Mật khẩu (password) đã được điền sẵn trong chuỗi JSON, bạn không cần thay đổi hai thông số này. Và nhớ chọn demo environment
4.	Bấm nút Send màu xanh ở góc phải.
 

2.	Check phí – tạo đơn
1.	Check phí
Mô tả
API này hỗ trợ khách hàng check phí vận chuyển khi tạo đơn hàng.
Thông tin API
Thuộc tính	UAT	Production
URL	https://demoopenapi.jtexpress.vn/webopenplatformapi/api/spmComCost/getComCost	https://ylopenapi.jtexpress.vn/webopenplatformapi/api/spmComCost/getComCost
Method	POST	POST
Content-Type	application/x-www-form-urlencoded	application/x-www-form-urlencoded
Response Type	JSON	JSON
ApiAccount (UAT)	669375073659916329	-
PrivateKey (Test)	6e93e0d4344e47f0a4af7e4e75af955e	-

Headers
Tham số	Kiểu	Bắt buộc	Mô tả
apiAccount	Number	Y	apiAccount trong Quản lý ứng dụng
digest	String	Y	Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp	Number	Y	Thời gian (ms), Múi giờ: UTC+7

Request Parameters
Tham số	Kiểu	Bắt buộc	Mô tả
bizContent	String	Y	Thông số nghiệp vụ chuyển thành chuỗi JSON

Thông số nghiệp vụ (bizContent)
Thông tin cơ bản
Tham số	Kiểu	Bắt buộc	Ví dụ	Mô tả
customerCode	String(30)	Y	084LC02000	Mã khách hàng (Bưu cục hợp tác với khách hàng cung cấp)
password	String	Y	H5CD3zE6	Mật khẩu xác thực (Tham khảo ở Hướng dẫn xác thực)
weight	BigDecimal	Y	-	Trọng lượng, đơn vị kg
productType	BigDecimal	Y	-	Loại hàng hóa (Default: EXPRESS)
goodsType	String	Y	-	Loại hàng hóa:<br/>bm000001: Document<br/>bm000010: Goods<br/>bm000011: Fresh
selfAddress	int	N	-	0: Sử dụng địa chỉ của J&T<br/>1: Sử dụng địa chỉ hành chính quốc gia

Thông tin người gửi (sender)
Tham số	Kiểu	Bắt buộc	Mô tả
prov	String(40)	Y	Tỉnh gửi
city	String(40)	N	Quận, thành phố gửi (Địa chỉ mới không cần điền)
area	String(40)	Y	Phường xã gửi

Thông tin người nhận (receiver)
Tham số	Kiểu	Bắt buộc	Mô tả
prov	String(40)	Y	Tỉnh người nhận
city	String(40)	N	Quận, thành phố người nhận (Địa chỉ mới không cần điền)
area	String(40)	Y	Phường xã nhận

Request Example
{
  "customerCode": "084LC02435",
  "password": "AEA94DA3E234D9A6641B93C969CAC0BD",
  "weight": 0.5,
  "productType": "EXPRESS",
  "goodsType": "bm000001",
  "goodsValue": 50000,
  "selfAddress": 1,
  "codMoney": 50000,
  "sender": {
    "prov": "Thành phố Hồ Chí Minh",
    "city": "Quận 1",
    "area": "Phường Đa Kao"
  },
  "receiver": {
    "prov": "Thành phố Hồ Chí Minh",
    "city": "Quận 1",
    "area": "Phường Đa Kao"
  }
}

cURL Example
curl --location 'https://demoopenapi.jtexpress.vn/webopenplatformapi/api/spmComCost/getComCost' \
--header 'timestamp: 1111111' \
--header 'apiAccount: 669375073659916329' \
--header 'User-Agent: Apifox/1.0.0 (https://apifox.com)' \
--header 'digest: JwmUEkFjvlIWHP0Sza9J4Q==' \
--header 'Content-Type: application/x-www-form-urlencoded' \
--header 'Cookie: acw_tc=80013c9717628290215994576ee82f16bd62cf1beeeafc65ecbe3508e4' \
--data-urlencode 'bizContent={"customerCode":"084LC02435","password":"AEA94DA3E234D9A6641B93C969CAC0BD","weight":0.5,"productType":"EXPRESS","goodsType":"bm000001","goodsValue":50000,"selfAddress":1,"codMoney":50000,"sender":{"prov":"Thành phố Hồ Chí Minh","city":"Quận 1","area":"Phường Đa Kao"},"receiver":{"prov":"Thành phố Hồ Chí Minh","city":"Quận 1","area":"Phường Đa Kao"}}'

Response
Cấu trúc Response
Tham số	Kiểu	Bắt buộc	Mô tả
code	String(10)	Y	1: success, các loại response khác đều thất bại
msg	String(100)	Y	Thông tin response
data	Object	Y	Tham số nghiệp vụ

Dữ liệu trả về (data)
Tham số	Kiểu	Bắt buộc	Mô tả
price	String(40)	Y	Tổng cước sau chiết khấu trước VAT (VND)
codfee	String(20)	Y	Phí thu hộ COD (VND)
insurancefee	String(20)	Y	Phí khai giá (VND)
afterTaxFee	Number	-	Phí sau thuế
standardTotalFee	Number	-	Tổng phí chuẩn

Response Example
{
    "code": "1",
    "msg": "success",
    "data": {
        "price": 15000,
        "insuranceFee": 0,
        "afterTaxFee": 15000,
        "standardTotalFee": 15000.00
    }
}


2. Tạo đơn
API này được sử dụng để đẩy dữ liệu đơn hàng từ hệ thống của khách hàng sang hệ thống của J&T Express.
Thông tin kết nối
Thuộc tính	Chi tiết
URL (UAT & Prod)	Link

Method	POST
Content-Type	application/x-www-form-urlencoded
Thông số nghiệp vụ (bizContent)
Đây là chuỗi JSON chứa toàn bộ thông tin đơn hàng.
1.	Thông tin cơ bản
Tham số	Bắt buộc	Kiểu	Mô tả
customerCode	Y	String	Mã khách hàng (VD: 084LC02435)
password	Y	String	Mật khẩu đã mã hóa (VD: 5BD33CC1C840969CD7760DE7339F5A78)
txlogisticId	Y	String(50)	Mã đơn hàng của khách hàng. Lưu ý: Phải là duy nhất, không được trùng lặp.
orderType	Y	Int	1: Đơn bình thường (Default)
2: Đơn chuyển hoàn
serviceType	Y	Int	1: J&T đến lấy hàng (Pickup)
6: Khách mang ra bưu cục (Drop off)
payType	Y	String	PP_PM: Thanh toán cuối tháng
PP_CASH: Người gửi thanh toán
CC_CASH: Người nhận thanh toán
productType	Y	String	Phân loại dịch vụ: EXPRESS, FAST, SUPER
goodsType	Y	String	Loại hàng: bm000001 (Tài liệu), bm000010 (Hàng hóa), bm000011 (Đồ tươi sống)
deliveryType	Y	Int	1: Phát bình thường
2: Khách tự đến bưu cục lấy
isInsured	Y	Int	1: Có khai giá, 0: Không khai giá
isCallBeforeReturn	N	Int	1: Gọi cho người gửi, 0: Không gọi cho người. Là dịch vụ cho phép Shipper gọi cho người gửi trước khi đơn hàng được chuyển hoàn. Shipper chỉ gọi 1 lần. Nếu không liên lạc được sẽ gửi SMS đến người gửi.
stayWarehouseDays	N	Int	Theo quy định vận hành của J&T. Sau 3 lần (ngày) giao hàng thất bại cho người nhận sẽ tiến hành chuyển hoàn đơn hàng về cho người gửi. Với dịch vụ này, cho phép người gửi truyền vào. 
Số ngày lưu kho thêm trước khi chuyển hoàn. 
Phí lưu kho: 2.000đ/ ngày lưu kho thực tế.
2.	Thông tin Đối tượng (Sender & Receiver)
Cả sender (Người gửi) và receiver (Người nhận) đều là Object chứa các trường sau:
Tham số	Bắt buộc	Kiểu	Mô tả
name	Y	String	Tên người gửi/nhận
mobile	Y	String	Số điện thoại
prov	Y	String	Tỉnh/Thành phố
city	N	String	Quận/Huyện
area	Y	String	Phường/Xã
address	Y	String	Địa chỉ chi tiết (Số nhà, đường...)
The detailed address of the sender or recipient cannot exceed 250 characters and cannot be less than 4 characters
3.	Thông tin Hàng hóa (packageInfo & items)
packageInfo (Thông tin tổng quan kiện hàng - Object):
•	weight (Y): Tổng trọng lượng (kg). Mức cho phép: 0.01 - 999.00.
•	length, width, height (N): Kích thước Dài, Rộng, Cao (cm).
items (Chi tiết các sản phẩm - Array of Objects):
•	itemName (Y - String(500)): Tên sản phẩm.
•	englishName (Y - String(100)): Tên tiếng Anh.
•	number (Y): Số lượng.
•	itemValue (Y): Đơn giá (VND).
•	weight (N): Trọng lượng của sản phẩm này.
4.	Phí & Tiền thu hộ
Tham số	Bắt buộc	Kiểu	Mô tả
codMoney	N	String	Số tiền thu hộ COD (VND). min 0.01, max 30,000,000
goodsValue	N	Double	Giá trị hàng hóa (Dùng để tính phí bảo hiểm nếu isInsured = 1). Max: 30,000,000
remark	N	String	Ghi chú đơn hàng (VD: Cho xem hàng)
Lưu ý: Nếu muốn truyền codMoney hoặc goodsValue = 0 thì không truyền 2 giá trị này vào request
Request example
{
  "txlogisticId": "ENTER_YOUR_TXLOGISTICID",
  "isCallBeforeReturn": 1,
  "stayWarehouseDays": 3,
  "customerCode": "084LC02435",
  "password": "5BD33CC1C840969CD7760DE7339F5A78",
  "serviceType": 6,
  "orderType": 1,
  "deliveryType": 1,
  "remark": "COD: ₫679000",
  "payType": "PP_PM",
  "codMoney": "10000",
  "goodsType": "bm000010",
  "selfAddress": 1,
  "sender": {
    "name": "zhan",
    "mobile": "02323232323",
    "prov": "Thành phố Hồ Chí Minh",
    "city": "Quận 10",
    "area": "Phường 07",
    "address": "Phường 07"
  },
  "receiver": {
    "name": "ffff",
    "mobile": "0378456963",
    "prov": "Tỉnh Gia Lai",
    "city": "Huyện Chư Păh",
    "area": "Xã Ia Phí",
    "address": "test"
  },
  "sendEndTime": "2026-03-18 11:25:00",
  "packageInfo": {
    "weight": 18,
    "height": 50,
    "length": 120,
    "width": 100
  },
  "items": [
    {
      "itemName": "SET BỘ SWEATER MỎNG ",
      "englishName": "KS1893S",
      "number": "1",
      "itemValue": "315000",
      "weight": "0.35"
    },
    {
      "itemName": "QUẦN NGỐ",
      "englishName": "VGU2408S",
      "number": "1",
      "itemValue": "229000",
      "weight": "1"
    }
  ],
  "productType": "EXPRESS"
}
Curl Example
curl --location 'https://demoopenapi.jtexpress.vn/webopenplatformapi/api/order/addOrder' \
--header 'timestamp: 1111111' \
--header 'apiAccount: 904932532255035776' \
--header 'User-Agent: Apifox/1.0.0 (https://apifox.com)' \
--header 'Content-Type: application/x-www-form-urlencoded' \
--data-urlencode 'bizContent={"isExchange":"1","codMoney":null,"payType":"PP_PM","customerCode":"084LC02435","password":"5BD33CC1C840969CD7760DE7339F5A78","txlogisticId":"ooooo6756ooooo","orderType":"1","selfAddress":1,"serviceType":"1","productType":"EXPRESS","goodsType":"bm000010","partSign":"0","deliveryType":"1","sender":{"name":"09059187102","mobile":"0213254587","prov":"Hồ Chí Minh","city":"","area":"Phường Tân Định","address":"aaaa"},"receiver":{"name":"PUMA VIETNAM","mobile":"+842743899517","prov":"Hồ Chí Minh","city":"","area":"Phường Tân Định","address":"Block 02, Đường số 3, VSIP II, Phường Hòa Phú, Thành phố Thủ Dầu Một Bình Dương"},"items":[{"itemName":"T1","englishName":"T1","number":"1","itemValue":"139000","weight":"0.15"}],"packageInfo":{"weight":"8.25","height":"81.00","length":"41.00","width":"32.00","volume":"17.71"},"sendStartTime":"2026-01-24 15:13:45","sendEndTime":"2026-01-24 19:13:45","isInsured":"0","goodsValue":11111,"transportType":"EXPRESS","remark":"Cho phép đồng kiểm"}'
________________________________________
Dữ liệu trả về (Response)
Nếu thành công ("code": "1"), hệ thống J&T sẽ trả về Object data chứa:
•	txlogisticId: Mã đơn hàng của bạn.
•	billCode: Mã vận đơn của J&T (Dùng để in tem, tra cứu hành trình).
•	sortLine: Mã tuyến phân loại đường bay/xe.
•	inquiryFee: Tổng phí vận chuyển (VND).
Response example
{
    "code": "1",
    "msg": "success",
    "data": {
        "success": "true",
        "txlogisticId": "ENTER_YOUR_TXLOGISTICID",
        "billCode": "802400541997",
        "sortLine": "660-269M01-015",
        "inquiryFee": 21600
    }
}

3. Dịch vụ Đơn nhiều kiện | OPEN API
J&T giới thiệu đến Quý khách hàng dịch vụ Đơn nhiều kiện
 

1.	Bối cảnh 
Một số khách hàng doanh nghiệp có nhu cầu gửi nhiều kiện hàng đến cùng một người nhận cùng lúc nhưng không thể đóng gộp thành một kiện duy nhất như:
•	Hàng hóa được xuất phát từ nhiều kho hoặc nhiều nhà cung cấp khác nhau, có thể là từ nước ngoài.
•	Kích thước hoặc trọng lượng hàng hóa vượt quá giới hạn đóng gói của một kiện hàng.
•	Một đơn hàng bao gồm nhiều sản phẩm được đóng gói riêng biệt để đảm bảo an toàn vận chuyển.
•	Nhu cầu quản lý tồn kho và xuất hàng theo từng kiện độc lập.

Vấn đề được giải quyết
•	Đảm bảo nhận - giao hàng đồng thời, tối ưu trải nghiệm người nhận
•	Tối ưu thu hộ COD 1 lần duy nhất
•	Tất cả thông tin đối soát chỉ trên 1 kiện hàng

2.	Tổng quan quy trình
Tạo đơn hàng
	•	Tạo đơn nhiều kiện cùng lúc trên 1 Params Input
•	Thông tin Đơn hàng đại diện tất cả cho các đơn con được dùng để đối soát với kế toán. Chỉ có đơn hàng Mẹ mới có thông tin cước phí và các khoảng phí khác
•	Thông tin COD, Giá trị hàng hóa, Trọng lượng đều tính trên đơn hàng Mẹ - Là tổng của tất cả các đơn hàng cộng lại: Đơn Mẹ (Master Parcel) và Đơn Con (Child Parcel)
This content is only supported in a Feishu Docs
Nhận kiện	•	Shipper/ Bưu cục quét 'Nhận kiện' chỉ khi đã có đầy đủ tất cả các kiện hàng 
Chỉnh sửa đơn	•	Chỉ được chỉnh sửa đơn hàng trước khi 'Nhận kiện' trên đơn hàng Mẹ (Master Parcel)
•	Thông tin Người nhận - Người gửi nếu được chỉnh sửa sẽ đồng bộ cho tất cả đơn hàng con
In đơn	•	Truyền vào mã vận đơn của đơn Mẹ (Master Parcel)
=> In ra tất cả đơn hàng liên quan gồm cả Đơn Mẹ (Master Parcel) và Đơn Con (Child Pracel)
•	Mẫu giấy in mặc định từ API là A6
Hành trình đơn	•	Đơn hàng con (Child Parcel) vẫn được quét bình thường như 1 kiện hàng độc lập 
•	Hành trình vận chuyển của đơn hàng Mẹ (Master Parcel) và đơn hàng con (Child Parcel) không có ràng buộc hay đồng bộ hành trình với nhau. 
•	Có thể tra cứu/ nhận thông tin hành trình đơn Mẹ và đơn con tại API tra cứu hành trình đơn và Webhook
Phát hàng	•	Chỉ khi tất cả đơn hàng Mẹ - Con đã sẵn sàng tại Bưu cục phát thì Shipper mới được phép giao hàng đến người nhận 
•	Trường hợp không đủ kiện hàng do thất lạc/ hư hỏng
=> Chuyển tất cả kiện hàng về cho người gửi. Hoặc xử lý theo cam kết hợp đồng giữa 2 bên.
3.	API liên quan
1.	API Tạo đơn 
a. Input 
•	Update dựa trên Open API đang có: https://ylopenapi.jtexpress.vn/webopenplatformapi/api/order/addOrder
Tên	Loại	Bắt buộc	Ví dụ	Mô tả
totalQuantity	String(5)	Y	3	- Tổng số kiện hàng. Tương ứng với số items (array) trong childOrders (array)
- Giới hạn 99 kiện 
- Đối với SF giới hạn 9 kiện vì billcode vượt quá 20 ký tự 
sender	Object	Y		
brandname	String(5)	N	SF	- Trường bổ sung
- Viết ngắn gọn tên thương hiệu của người gửi 
Ví dụ: SS, OPPO, SF, FUTA, CPS...
- Được hiển thị trên mẫu bill để phân biệt thương hiệu người gửi
receiver	Object	Y		
companyname	String(25)	N	DIENMAYXANH	- Trường bổ sung 
- Tên cửa hàng nhận kiện, dùng để hiển thị trên mẫu bill để nhận biết chính xác cửa hàng cần giao 
- 25 là số ký tự lý tưởng để hiển thị trên mẫu bill
- Nếu input trên 25 vẫn cho lưu, nhưng mẫu in chỉ hiển thị tối đa 25 ký tự 
items	Array	N		Thông tin chung của đơn hàng Mẹ (Master Parcel) được nhập tại array/object này
packageInfo	Object	Y		
- Lấy 1 đơn đại diện làm đơn Mẹ (Master Parcel). Đơn hàng Mẹ được dùng để đối soát với kế toán. Chỉ có đơn hàng Mẹ mới có thông tin cước phí và các khoảng phí khác
- Thông tin COD, Giá trị hàng hóa
- Trọng lượng đều tính trên đơn hàng Mẹ - Là tổng của tất cả các đơn hàng cộng lại: Đơn Mẹ (Master Parcel) và Đơn Con (Child Parcel). Tối đa là 999kg 
childOrders	Array	N	Mỗi Array tương ứng với 1 đơn hàng con
txlogisticId	String	N	ORDER002	Mã đơn đặt khách hàng của đơn hàng con 
Không được trùng lặp
weight	String(80)	Y	0.01kg	- Đơn vị: kg
0.01kg ≤ weight≤ 999.00kg
height	String(20)	N	50	Đơn vị: cm
1.00cm≤height≤180.00cm
length	String(20)	N	50	Đơn vị: cm
1.00cm≤length≤320.00cm
width	String(20)	N	50	Đơn vị: cm
1.00cm≤width≤100.00cm
items	Array	N		Thông tin hàng hóa của đơn hàng con 
itemName	String(500)	Y	3xThùng 5 lốc sữa đặc	Nội dung hàng hóa
Nếu input nhiều hơn vẫn cho lưu, nhưng hệ thống tự cắt đi tại 500 ký tự
englishName	String(100)	Y	3xBox of 5 packs of condensed milk	Tên tiếng Anh sản phẩm
Nếu input nhiều hơn vẫn cho lưu, nhưng hệ thống tự cắt đi tại 100 ký tự
number	String(20)	Y	3	Số kiện, giới hạn 250 kiện
goodsValue	double	N	500000	- Giá trị hàng hóa của đơn hàng con. Dùng để tham khảo khi có bồi thường xảy ra. 

Lưu ý: 
•	Cước phí đơn hàng chỉ tính trên đơn hàng Mẹ (Master)
•	Trọng lượng tính phí vẫn theo quy tắc cũ: Dựa theo trọng lượng "packageInfo > weight" hoặc trọng lượng quy đổi từ kích thước. Cái nào nặng hơn thì cước phí tính trên trọng lượng đó
•	Trọng lượng của đơn hàng Mẹ "packageInfo > weight" phải nhập vào là TỔNG TRỌNG LƯỢNG của Tất cả kiện hàng Mẹ - Con 
•	Điều kiện: phải luôn có trọng lượng lớn hơn Tổng trọng lượng của các đơn hàng Con (Child Parcel) mới được tạo đơn hợp lệ
Ví dụ: Đơn hàng có 3 kiện con, mỗi kiện là 2kg => Đơn hàng Mẹ phải có trọng lượng ít nhất là 6kg mới được phép tạo đơn thành công

{
  "customerCode": "084LC02435",
  "password": "5E07CD7D02D200E47648226736176000",
  "txlogisticId": "SF0000000000041",
  "orderType": 1,
  "selfAddress": 1,
  "serviceType": 1,
  "payType": "PP_PM",
  "productType": "EXPRESS",
  "goodsType": "bm000010",
  "deliveryType": 1,
  "isExchange": "0",
  "isCallBeforeReturn": 1,
  "stayWarehouseDays": 0,
  "isInsured": 1,
  "goodsValue": "30000000",
  "codMoney": "25000000",
  "transportType": "EXPRESS",
  "remark": "Hàng dễ vỡ, vui lòng kiểm tra trước khi giao",
  "totalQuantity": 3,
  "sender": {
    "name": "Nguyen Van A",
    "mobile": "0901234567",
    "prov": "Thành phố Hồ Chí Minh",
    "city": "Quận 1",
    "area": "Phường Đa Kao",
    "address": "123 Vo Van Ngan",
    "brandname": "SF"
  },
  "receiver": {
    "name": "Tran Thi B",
    "mobile": "0912345678",
    "prov": "Thành phố Hồ Chí Minh",
    "city": null,
    "area": "Phường An Phú",
    "address": "456 Le Duc Tho",
    "companyname": "DIENMAYXANH"
  },
  "items": [
    {
      "itemName": "Đơn hàng nhiều kiện cho khách A",
      "englishName": "Multi-package order for customer A",
      "number": "1",
      "itemValue": "500000",
      "weight": "0.5"
    }
  ],
  "packageInfo": {
    "weight": "500",
    "height": "20",
    "length": "30",
    "width": "25",
    "volume": "0.25"
  },
  "childOrders": [
    {
      "txlogisticId": "TEST580",
      "weight": "70",
      "height": "20",
      "length": "30",
      "width": "25",
      "items": [
        {
          "itemName": "Áo thun nam",
          "englishName": "T-Shirt",
          "number": "2",
          "goodsValue": 1000000
        }
      ]
    },
    {
      "txlogisticId": "TEST581",
      "weight": "70",
      "height": "20",
      "length": "30",
      "width": "25",
      "items": [
        {
          "itemName": "Thắt lưng da",
          "englishName": "Leather belt",
          "number": "2",
          "goodsValue": 1500000
        }
      ]
    },
    {
      "txlogisticId": "TEST582",
      "weight": "70",
      "height": "20",
      "length": "30",
      "width": "25",
      "items": [
        {
          "itemName": "Quần jean",
          "englishName": "Jeans",
          "number": "1",
          "goodsValue": 2000000
        }
      ]
    }
  ]
}

b. Output
•	Số đơn hàng con được tạo thành công, tương đương với số array childOrders trong input
•	Billcode các đơn có định dạng {Mã đơn hàng Mẹ-x/n} 
x: số tự tự đơn hàng, bắt đầu từ số 2; n: tổng số đơn hàng
Ví dụ: 801110221777 (đơn Mẹ), 801110221777-2/3 (đơn con), 801110221777-3/3 (đơn con)
•	Bổ sung Array Order để hiển thị thông tin kiện hàng con 
Tên	Loại	Bắt buộc	Ví dụ	Mô tả
orders	Array	Y		Thông tin đơn hàng con
billCode	String(20)	Y	801110221777-2/3	Mã vận đơn Con
txlogisticId	String(20)	Y	ORDER002	Mã đơn khách hàng

{
    "code": "1",
    "msg": "success",
    "data": {
        "success": "true",
        "txlogisticId": "SF0000000000041",
        "billCode": "SF0000000000041",
        "billCodes": [
            "SF0000000000041",
            "SF0000000000041-2/3",
            "SF0000000000041-3/3"
        ],
        "sortLine": "800--"
    }
}
 
2.	API In đơn 
•	Update trên API in đơn hàng loạt
https://ylopenapi.jtexpress.vn/webopenplatformapi/api/print/printOrders
•	Truyền vào mã vận đơn của đơn Mẹ (Master Parcel)
=> In ra tất cả đơn hàng liên quan gồm cả Đơn Mẹ (Master Parcel) và Đơn Con (Child Pracel)
•	Cho phép chọn in theo nhiều form giấy khác nhau
Tên	Loại	Bắt buộc	Ví dụ	Mô tả
multi	String(20)	Y	1	Dùng để xác nhận có phải là đơn hàng nhiều kiện hay không
- 0: Đơn hàng bình thường. Nếu không truyền mặc định là 0. Kết quả in ra theo form đơn hàng thông thường 
- 1: Xác định là đơn hàng nhiều kiện. In theo format đơn nhiều kiện. 
size	String(20)	Y	A6M	- Truyền vào kích thước in bill mong muốn 
- Nếu không truyền, mặc định trả về khổ giấy in mặc định 
(A7M:76 x130mm)
(A6M:100x150mm)
(A5M: 148 x 210 mm)
(A4M: 210 x 297 mm)
(K80M: 74 x 80 mm) - mẫu mặc định
•	Form mẫu đơn nhiều kiện (dự kiến): 
Đơn hàng Mẹ: 
  
Đơn hàng Con:


3.	API Check phí
•	API Check phí không thay đổi, vì cước phí chỉ tính trên đơn hàng Mẹ (Master Parcel)
https://ylopenapi.jtexpress.vn/webopenplatformapi/api/spmComCost/getComCost

4.	API Hủy đơn
•	Vẫn sử dụng trên API hiện có
https://ylopenapi.jtexpress.vn/webopenplatformapi/api/order/cancelOrder
•	Chỉ cho phép hủy thành công trên đơn hàng Mẹ (Master Parcel)
•	Đơn hàng Mẹ bị hủy => Đồng thời các đơn hàng con cũng Hủy theo

5.	API Chỉnh sửa đơn hàng
•	Vẫn sử dụng trên API hiện có (Tiêu chuẩn)
https://ylstandard.jtexpress.vn/jts-vnm-service-order/order/updateOrder'
•	Chỉ cho phép chỉnh sửa đơn hàng Mẹ (Master Parcel)

6.	Hành trình vận chuyển
•	Khi vận chuyển, đơn hàng con (Child Parcel) vẫn được quét bình thường như 1 kiện hàng độc lập 
•	Hành trình vận chuyển của đơn hàng Mẹ (Master Parcel) và đơn hàng con (Child Parcel) không có ràng buộc hay đồng bộ hành trình với nhau. 
•	Có thể tra cứu/ nhận thông tin hành trình đơn Mẹ và đơn con tại API tra cứu hành trình đơn và Webhook

OPEN API _ Hành trình đơn
Mô tả
API này được sử dụng để tra cứu thông tin hành trình đơn hàng theo mã vận đơn.

Thông tin API
Thuộc tính	UAT	Production
URL	https://demoopenapi.jtexpress.vn/webopenplatformapi/api/logistics/trace	https://ylopenapi.jtexpress.vn/webopenplatformapi/api/logistics/trace
Method	POST	POST
Content-Type	application/x-www-form-urlencoded	application/x-www-form-urlencoded
Response Type	JSON	JSON
ApiAccount (UAT)	669375073659916329	-
PrivateKey (Test)	6e93e0d4344e47f0a4af7e4e75af955e	-

Headers
Tham số	Kiểu	Bắt buộc	Mô tả
apiAccount	Number	Y	apiAccount trong Quản lý ứng dụng
digest	String	Y	Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp	Number	Y	Thời gian (ms), Múi giờ: UTC+7

Request Parameters
Tham số	Kiểu	Bắt buộc	Mô tả
bizContent	String	Y	Thông số nghiệp vụ chuyển thành chuỗi JSON

Thông số nghiệp vụ (bizContent)
Tham số	Kiểu	Bắt buộc	Ví dụ	Mô tả
customerCode	String(30)	Y	084LC02000	Mã khách hàng (Bưu cục hợp tác với khách hàng cung cấp)
password	String	Y	H5CD3zE6	Mật khẩu xác thực (Tham khảo ở Hướng dẫn xác thực)
txlogisticId	String	Y	TESTID000001	Mã đơn đặt khách hàng (Không được trùng lặp)
billcodes	String(500)	Y	-	Mã vận đơn (Hỗ trợ tra cứu tối đa 30 đơn, mỗi đơn cách nhau bởi dấu phẩy)

Request Example
{
  "billCodes": "802400815477",
  "txlogisticId": "TESTWEBHOOKRETURNORDER4",
  "customerCode": "084LC02435",
  "password": "AEA94DA3E234D9A6641B93C969CAC0BD"
}

cURL Example
curl --location 'https://demoopenapi.jtexpress.vn/webopenplatformapi/api/logistics/trace' \
--header 'timestamp: 1111111' \
--header 'apiAccount: 669375073659916329' \
--header 'User-Agent: Apifox/1.0.0 (https://apifox.com)' \
--header 'digest: Rc2WeSAopL8vVM6mhVm4+g==' \
--header 'Content-Type: application/x-www-form-urlencoded' \
--header 'Cookie: acw_tc=80013c9717628290215994576ee82f16bd62cf1beeeafc65ecbe3508e4' \
--data-urlencode 'bizContent={"billCodes":"802400815477","txlogisticId":"TESTWEBHOOKRETURNORDER4","customerCode":"084LC02435","password":"AEA94DA3E234D9A6641B93C969CAC0BD"}'

Response
Cấu trúc Response
Tham số	Kiểu	Bắt buộc	Mô tả
code	String(10)	Y	1: success, các loại response khác đều thất bại
msg	String(100)	Y	Thông tin response
data	Array	Y	Mảng thông tin hành trình

Dữ liệu trả về (data)
Tham số	Kiểu	Bắt buộc	Mô tả
billCode	String(30)	Y	Mã vận đơn
details	Array	Y	Chi tiết hành trình

Chi tiết hành trình (details)
Tham số	Kiểu	Bắt buộc	Mô tả
scanTime	String	Y	Thời gian thao tác
desc	String	Y	Mô tả hành trình
scanTypeCode	int	Y	Mã loại thao tác
scanTypeName	String	Y	Loại thao tác
scanNetworkName	String	Y	Trạm thao tác
scanNetworkId	String	Y	ID Bưu cục
staffName	String	Y	Tên nhân viên
staffContact	String	N	Thông tin liên hệ nhân viên
scanNetworkContact	String	N	Liên hệ Bưu cục
scanNetworkProvince	String	Y	Tỉnh của Bưu cục
scanNetworkCity	String	Y	Thành phố Bưu cục
scanNetworkArea	String	Y	Phường, xã Bưu cục
pictureUrl	Array	N	Hình ảnh thao tác

Mã loại thao tác (scanTypeCode)
Code	Tên	Mô tả
106	Picked Up	Nhận hàng
109	Departure	Quét mã gửi hàng
110	Arrival	Quét hàng đến
112	On Delivery	Quét phát hàng
113	Delivered	Ký nhận CPN
116	Returning	Đang chuyển hoàn
117	Returned Sign	Đã ký nhận hoàn trả
118	Delivery Problem	Kiện vấn đề phát hàng
120	Return Problem	Kiện vấn đề chuyển hoàn

Response Example
{
    "code": "1",
    "msg": "success",
    "data": [
        {
            "billCode": "802400815477",
            "details": [
                {
                    "scanTime": "2025-11-04 10:22:15",
                    "desc": "【(HCM) Mai Thị Lựu-Quận 1】,【Éc Éc/】báo Kiện vấn đề. Nguyên nhân:【Người gửi yêu cầu chuyển hoàn】",
                    "scanTypeCode": 118,
                    "scanTypeName": "Quét kiện vấn đề",
                    "scanNetworkName": "(HCM) Mai Thị Lựu",
                    "scanNetworkCity": "Quận 1",
                    "pictureUrl": [
                        "https://uat-jmsvn-file.jtexpress.vn/osb180low365del/yl-web-jmsvn-app-bc/scan_problem/20251104/XbXUdwBcm7_WA_110_802400815477_1762226532905867_9840.jpg?Expires=1763434944&OSSAccessKeyId=LTAI5tCsiaRyqcSSsHS8yToe&Signature=OpIdmb89oh9H0pzGX2E1atNyi9E%3D&response-content-type=%2A%2F%2A"
                    ]
                },
                {
                    "scanTime": "2025-11-04 10:21:59",
                    "desc": "【(HCM) Mai Thị Lựu-Quận 1】,【Éc Éc/0896666036】đang giao hàng",
                    "scanTypeCode": 112,
                    "scanTypeName": "Quét phát hàng",
                    "scanNetworkName": "(HCM) Mai Thị Lựu",
                    "staffName": "Éc Éc",
                    "staffContact": "0896666036",
                    "scanNetworkCity": "Quận 1"
                },
                {
                    "scanTime": "2025-11-04 10:21:50",
                    "desc": "Hàng đã đến bưu cục【(HCM) Mai Thị Lựu-Quận 1】",
                    "scanTypeCode": 110,
                    "scanTypeName": "Xuống hàng kiện đến",
                    "scanNetworkName": "(HCM) Mai Thị Lựu",
                    "scanNetworkCity": "Quận 1"
                },
                {
                    "scanTime": "2025-11-04 10:21:19",
                    "desc": "Hàng gửi đi từ bưu cục【(HCM) Mai Thị Lựu-Quận 1】",
                    "scanTypeCode": 109,
                    "scanTypeName": "Gửi hàng",
                    "scanNetworkName": "(HCM) Mai Thị Lựu",
                    "scanNetworkCity": "Quận 1"
                },
                {
                    "scanTime": "2025-11-04 10:19:46",
                    "desc": "【(HCM) Mai Thị Lựu-Quận 1】,Nhân viên【Éc Éc/0896666036】đã lấy hàng",
                    "scanTypeCode": 106,
                    "scanTypeName": "Nhận hàng",
                    "scanNetworkName": "(HCM) Mai Thị Lựu",
                    "staffName": "Éc Éc",
                    "staffContact": "0896666036",
                    "scanNetworkCity": "Quận 1",
                    "pictureUrl": [
                        "https://uat-jmsvn-file.jtexpress.vn/osb180low365del/yl-web-jmsvn-app-bc/scan_taking/20251104/g0vatFxfkM_WA_10_802400815477_1762226384325609_3125.jpg?Expires=1763434944&OSSAccessKeyId=LTAI5tCsiaRyqcSSsHS8yToe&Signature=Jibxxq7lttJDYIOAjRWiIE2FMi4%3D&response-content-type=%2A%2F%2A"
                    ]
                }
            ]
        }
    ]
}

Lưu ý
•	Hành trình được sắp xếp theo thứ tự thời gian từ mới nhất đến cũ nhất
•	pictureUrl chỉ có khi có hình ảnh được chụp trong quá trình thao tác
•	Một số trường như staffName, staffContact có thể không có tùy vào loại thao tác
•	Xác thực mã đơn: Hai tham số `billCodes` (Mã vận đơn) và `txlogisticId` (Mã đơn khách hàng) truyền lên bắt buộc phải khớp và cùng thuộc về một đơn hàng. Nếu truyền sai 1 trong 2 mã (không khớp nhau), hệ thống sẽ trả về hành trình rỗng.
•	Thời điểm bắt đầu hành trình: Hành trình chỉ bắt đầu được ghi nhận khi nhân viên J&T lấy kiện hàng thành công (Trạng thái Picked Up / Nhận hàng). Do đó, khoảng thời gian trước khi bưu tá lấy hàng, nếu bạn gọi API này thì sẽ chỉ nhận được hành trình rỗng.

OPEN API _ Hủy đơn
Mô tả
API này được sử dụng để hủy đơn chưa pickup sau khi đã tạo thành công.

Thông tin API
Thuộc tính	UAT	Production
URL	https://demoopenapi.jtexpress.vn/webopenplatformapi/api/order/cancelOrder	https://ylopenapi.jtexpress.vn/webopenplatformapi/api/order/cancelOrder
Method	POST	POST
Content-Type	application/x-www-form-urlencoded	application/x-www-form-urlencoded
Response Type	JSON	JSON
ApiAccount (UAT)	669375073659916329	-
PrivateKey (Test)	6e93e0d4344e47f0a4af7e4e75af955e	-

Headers
Tham số	Kiểu	Bắt buộc	Mô tả
apiAccount	Number	Y	apiAccount trong Quản lý ứng dụng
digest	String	Y	Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp	Number	Y	Thời gian (ms), Múi giờ: UTC+7

Request Parameters
Tham số	Kiểu	Bắt buộc	Mô tả
bizContent	String	Y	Thông số nghiệp vụ chuyển thành chuỗi JSON

Thông số nghiệp vụ (bizContent)
Tham số	Kiểu	Bắt buộc	Ví dụ	Mô tả
customerCode	String(30)	Y	084LC02000	Mã khách hàng (Bưu cục hợp tác với khách hàng cung cấp)
password	String	Y	H5CD3zE6	Mật khẩu xác thực (Tham khảo ở Hướng dẫn xác thực)
txlogisticId	String	Y	TESTID000001	Mã đơn đặt khách hàng (Không được trùng lặp)
billCode	String	N	-	Mã vận đơn
reason	String	Y	-	Nguyên nhân hủy

Request Example
{
  "customerCode": "084LC02435",
  "password": "AEA94DA3E234D9A6641B93C969CAC0BD",
  "txlogisticId": "VNSON291025004",
  "billCode": "802400829616",
  "reason": "Reason return"
}

cURL Example
curl --location 'https://demoopenapi.jtexpress.vn/webopenplatformapi/api/order/cancelOrder' \
--header 'timestamp: 1111111' \
--header 'apiAccount: 669375073659916329' \
--header 'User-Agent: Apifox/1.0.0 (https://apifox.com)' \
--header 'digest: DYDluGY3uSpYIuvROidxcA==' \
--header 'Content-Type: application/x-www-form-urlencoded' \
--header 'Cookie: acw_tc=80013c9717628290215994576ee82f16bd62cf1beeeafc65ecbe3508e4' \
--data-urlencode 'bizContent={"customerCode": "084LC02435","password": "AEA94DA3E234D9A6641B93C969CAC0BD","txlogisticId": "420702aaawqwewqe5","billCode": "802400136379","reason": "qqqq"}'

Response
Cấu trúc Response
Tham số	Kiểu	Bắt buộc	Mô tả
code	String(10)	Y	1: success, các loại response khác đều thất bại
msg	String(100)	Y	Thông tin response
data	Object	Y	Tham số nghiệp vụ

Dữ liệu trả về (data)
Tham số	Kiểu	Bắt buộc	Mô tả
billCode	String(20)	N	Mã vận đơn
txlogisticId	String(20)	Y	Mã đơn KH

Response Example
{
  "code": "1",
  "msg": "success",
  "data": {
    "txlogisticId": "420702aaawqwewaaqe5",
    "billCode": "802400594192"
  }
}

Lưu ý
•	Chỉ có thể hủy những đơn hàng chưa được pickup
•	billCode không bắt buộc nhưng nên cung cấp nếu có để tăng độ chính xác

OPEN API _ In đơn hàng loạt
Mô tả
API này được sử dụng để in đơn hàng loạt từ mã khách hàng. Có thể in tối đa 200 đơn hàng trong một lần gọi. Kết quả trả về là đường dẫn PDF.

Thông tin API
Thuộc tính	UAT	Production
URL	https://demoopenapi.jtexpress.vn/webopenplatformapi/api/print/printOrders	https://ylopenapi.jtexpress.vn/webopenplatformapi/api/print/printOrders
Method	POST	POST
Content-Type	application/x-www-form-urlencoded	application/x-www-form-urlencoded
Response Type	JSON	JSON
ApiAccount (UAT)	669375073659916329	-
PrivateKey (Test)	6e93e0d4344e47f0a4af7e4e75af955e	-

Headers
Tham số	Kiểu	Bắt buộc	Mô tả
apiAccount	Number	Y	apiAccount trong Quản lý ứng dụng
digest	String	Y	Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp	Number	Y	Thời gian (ms), Múi giờ: UTC+7

Request Parameters
Tham số	Kiểu	Bắt buộc	Mô tả
bizContent	String	Y	Thông số nghiệp vụ chuyển thành chuỗi JSON

Thông số nghiệp vụ (bizContent)
Tham số	Kiểu	Bắt buộc	Ví dụ	Mô tả
customerCode	String(30)	Y	084LC02000	Mã khách hàng (Bưu cục hợp tác với khách hàng cung cấp)
password	String	Y	H5CD3zE6	Mật khẩu xác thực (Tham khảo ở Hướng dẫn xác thực)
txlogisticIds	List<String>	Y	["TESTID000001","TESTID000002"]	Mã đơn đặt khách hàng (Tối đa 200 đơn)

Request Example
{
  "customerCode": "084LC02435",
  "password": "AEA94DA3E234D9A6641B93C969CAC0BD",
  "txlogisticIds": [
    "TESTWEBHOOKRETURNORDER4",
    "420702aaawqwewaaqe5",
    "801104217304"
  ]
}

cURL Example
curl --location 'https://demoopenapi.jtexpress.vn/webopenplatformapi/api/print/printOrders' \
--header 'apiAccount: 669375073659916329' \
--header 'digest: a3TDW7e3Yuvn9vLdyycZcA==' \
--header 'timestamp: 174903000' \
--header 'User-Agent: Apifox/1.0.0 (https://apifox.com)' \
--header 'Content-Type: application/x-www-form-urlencoded' \
--header 'Cookie: acw_tc=80013c9717628290215994576ee82f16bd62cf1beeeafc65ecbe3508e4' \
--data-urlencode 'bizContent={"customerCode":"084LC02435","password":"AEA94DA3E234D9A6641B93C969CAC0BD","txlogisticIds":["TESTWEBHOOKRETURNORDER4","420702aaawqwewaaqe5","801104217304"]}'

Response
Cấu trúc Response
Tham số	Kiểu	Bắt buộc	Mô tả
code	String(10)	Y	1: success, các loại response khác đều thất bại
msg	String(100)	Y	Thông tin response
data	String	Y	Đường dẫn PDF mẫu bill

Response Example
{
  "code": "1",
  "msg": "success",
  "data": "https://uat-jmsvn-file.jtexpress.vn/osb1del/yl-jmsvn-ccm-openapi-web-api/orderPrint/20251111/ca265185399c4e99b8f4cb384d530081.pdf?Expires=1762873779&OSSAccessKeyId=LTAI5tCsiaRyqcSSsHS8yToe&Signature=CxU9dN9J64e%2FL0YS7EEe%2FyfGJxo%3D&response-content-type=application%2Fpdf"
}

Cách sử dụng PDF URL
URL trong trường data là đường dẫn trực tiếp đến file PDF chứa tất cả vận đơn được yêu cầu.

Đặc điểm của URL:
•	Có thời hạn: URL có tham số Expires, sau thời gian này URL sẽ không còn hiệu lực
•	Truy cập trực tiếp: Có thể mở trực tiếp trên trình duyệt hoặc download
So sánh với API In đơn lẻ
Tính năng	In đơn lẻ	In đơn loạt
Số đơn tối đa	1	200
Định dạng trả về	Base64 trong JSON	URL trực tiếp
Thời gian tồn tại	Vĩnh viễn	Có thời hạn
Dung lượng response	Lớn (base64)	Nhỏ (chỉ URL)
Phù hợp cho	Tích hợp realtime	Batch processing

Lưu ý quan trọng
•	Giới hạn số lượng: Tối đa 200 đơn hàng mỗi lần gọi
•	Thời hạn URL: URL có thời hạn (xem tham số Expires), cần download trong thời gian quy định
•	Thứ tự: Các vận đơn trong PDF sẽ theo thứ tự trong mảng txlogisticIds
•	Đơn lỗi: Nếu có đơn không tồn tại hoặc lỗi, API vẫn tạo PDF cho các đơn hợp lệ
•	Format PDF: File PDF chứa tất cả vận đơn được ghép nối theo định dạng chuẩn của JnT Express
Xử lý lỗi
•	Kiểm tra code = "1" trước khi sử dụng URL
•	Xử lý trường hợp URL hết hạn bằng cách gọi lại API
•	Đảm bảo tất cả txlogisticIds đã được tạo đơn thành công trước khi gọi API in


OPEN API _ In đơn lẻ
Mô tả
API này được sử dụng để in đơn thông qua mã đơn hàng. Kết quả trả về là nội dung PDF được mã hóa base64.

Thông tin API
Thuộc tính	UAT	Production
URL	https://demoopenapi.jtexpress.vn/webopenplatformapi/api/order/printOrder	https://ylopenapi.jtexpress.vn/webopenplatformapi/api/order/printOrder
Method	POST	POST
Content-Type	application/x-www-form-urlencoded	application/x-www-form-urlencoded
Response Type	JSON	JSON
ApiAccount (UAT)	669375073659916329	-
PrivateKey (Test)	6e93e0d4344e47f0a4af7e4e75af955e	-

Headers
Tham số	Kiểu	Bắt buộc	Mô tả
apiAccount	Number	Y	apiAccount trong Quản lý ứng dụng
digest	String	Y	Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp	Number	Y	Thời gian (ms), Múi giờ: UTC+7

Request Parameters
Tham số	Kiểu	Bắt buộc	Mô tả
bizContent	String	Y	Thông số nghiệp vụ chuyển thành chuỗi JSON

Thông số nghiệp vụ (bizContent)
Tham số	Kiểu	Bắt buộc	Ví dụ	Mô tả
customerCode	String(30)	Y	084LC02000	Mã khách hàng (Bưu cục hợp tác với khách hàng cung cấp)
password	String	Y	H5CD3zE6	Mật khẩu xác thực (Tham khảo ở Hướng dẫn xác thực)
txlogisticId	String	Y	TESTID000001	Mã đơn đặt khách hàng (Không được trùng lặp)

Request Example
{
  "customerCode": "084LC02435",
  "password": "AEA94DA3E234D9A6641B93C969CAC0BD",
  "txlogisticId": "TESTWEBHOOKRETURNORDER4"
}

cURL Example
curl --location 'https://demoopenapi.jtexpress.vn/webopenplatformapi/api/order/printOrder' \
--header 'digest: 3IsrhVP1RRGsSKfUg/aDtw==' \
--header 'timestamp: 1111111' \
--header 'apiAccount: 669375073659916329' \
--header 'User-Agent: Apifox/1.0.0 (https://apifox.com)' \
--header 'Content-Type: application/x-www-form-urlencoded' \
--header 'Cookie: acw_tc=80013c9717628290215994576ee82f16bd62cf1beeeafc65ecbe3508e4' \
--data-urlencode 'bizContent={"customerCode":"084LC02435","password":"AEA94DA3E234D9A6641B93C969CAC0BD","txlogisticId":"TESTWEBHOOKRETURNORDER4"}'

Response
Cấu trúc Response
Tham số	Kiểu	Bắt buộc	Mô tả
code	String(10)	Y	1: success, các loại response khác đều thất bại
msg	String(100)	Y	Thông tin response
data	Object	Y	Tham số nghiệp vụ

Dữ liệu trả về (data)
Tham số	Kiểu	Bắt buộc	Mô tả
billCode	String(20)	N	Mã vận đơn
txlogisticId	String(20)	Y	Mã đơn KH
base64EncodeContent	String	Y	Thông tin PDF được mã hóa base64

Response Example
{
  "code": "1",
  "msg": "success",
  "data": {
    "txlogisticId": "TESTWEBHOOKRETURNORDER4",
    "billCode": "802400815477",
    "base64EncodeContent": "JVBERi0xLjQKJeLjz9MKMyAwIG9iago8PC9Db2xvclNwYWNlL0RldmljZUdyYXkvU3VidHlwZS9JbWFnZS9IZWlnaHQgNTc1L0ZpbHRlci9GbGF0ZURlY29kZS9UeXBlL1hPYmplY3QvV2lkdGggNTc0L0xlbmd0aCAzODcxL0JpdHNQZXJDb21wb25lbnQgOD4gbiAKMDAwMDEyNzUzMCAwMDAwMCBuIAp0cmFpbGVyCjw8L0luZm8gMzcgMCBSL0lEIFs8NTQ1ZjE1NTRlOWJkYTIzNTBlMDA5NDYyZjQyZmM2YmQ+PDc3ZTIzZjBiMjM4M2IyMzQ0YzdhY2VmMTIwYzBkOWJhPl0vUm9vdCAzNiAwIFIvU2l6ZSAzOD4+CnN0YXJ0eHJlZgoxMjc3NDAKJSVFT0YK"
  }
}

Cách sử dụng base64EncodeContent
Nội dung base64EncodeContent là file PDF được mã hóa base64. Để sử dụng:
1.	Decode base64 về binary data
2.	Lưu thành file .pdf hoặc hiển thị trực tiếp trên trình duyệt
Lưu ý
•	API này chỉ in được một đơn hàng mỗi lần gọi
•	Đơn hàng phải đã được tạo thành công trước khi có thể in
•	File PDF trả về là mẫu vận đơn chuẩn của JnT Express
•	Nên kiểm tra code = "1" trước khi xử lý base64EncodeContent


OPEN API _ Webhook
Tổng quan
Sau khi khách hàng cung cấp địa chỉ Webhook, hệ thống J&T sẽ tự động gửi thông tin cập nhật hành trình đơn hàng đến endpoint đó theo thời gian thực.
Tài liệu này mô tả chi tiết cấu trúc dữ liệu, quy tắc parse payload và yêu cầu phản hồi.

Thông tin API
Hạng mục	Giá trị
Phương thức (Method)	POST
Loại dữ liệu gửi (Content-Type)	application/x-www-form-urlencoded
Loại phản hồi (Response Type)	application/json
Thời gian (Timestamp)	Múi giờ UTC+7

Headers
Tên	Kiểu	Bắt buộc	Mô tả
apiAccount	Number	Y	Tài khoản API được cấp
digest	String	Y	Chuỗi mã hóa xác thực
timestamp	Number	Y	Thời gian gửi (ms, UTC+7)

Payload Request
Webhook gửi dữ liệu dạng form (x-www-form-urlencoded), trong đó trường bizContent chứa **chuỗi JSON đã encode**.

Ví dụ dữ liệu nhận thực tế:
bizContent=%7B%22billCode%22%3A%22802400227435%22%2C%22details%22%3A%5B%7B%22scanTime%22%3A%222025-10-29%22%2C%22scanTypeCode%22%3A103%2C%22scanTypeName%22%3A%22%E4%B8%8B%E5%8D%95%22%7D%5D%7D
Xử lý Payload
QUAN TRỌNG: Khi nhận webhook, **vui lòng decode bizContent trước**, sau đó parse JSON.
Ví dụ xử lý trong Node.js:

const decoded = decodeURIComponent(req.body.bizContent);
const data = JSON.parse(decoded);
console.log(data.billCode);
Ví dụ xử lý trong PHP:
$decoded = urldecode($_POST['bizContent']);
$data = json_decode($decoded, true);
echo $data['billCode'];

Cấu trúc dữ liệu nghiệp vụ (bizContent)
Cấu trúc chính
Trường	Kiểu dữ liệu	Bắt buộc	Mô tả
billCode	String(30)	Y	Mã vận đơn
details	Array	Y	Danh sách hành trình

Cấu trúc chi tiết (details)
Trường	Kiểu dữ liệu	Bắt buộc	Mô tả
scanTime	String	Y	Thời gian thao tác
desc	String	N	Mô tả hành trình
scanTypeCode	Int	Y	Mã loại thao tác
scanTypeName	String	Y	Tên loại thao tác (Tiếng Trung)
reason	String	N	Nguyên nhân lỗi (nếu có)
scanNetworkName	String	N	Tên Bưu cục quét
scanNetworkId	String	N	ID Bưu cục
scanNetworkProvince	String	N	Tỉnh của Bưu cục
scanNetworkCity	String	N	Thành phố của Bưu cục
scanNetworkArea	String	N	Phường / Xã của Bưu cục
scanNetworkContact	String	N	Liên hệ Bưu cục
scanByCode	String	N	Mã nhân viên thao tác
scanByName	String	N	Tên nhân viên thao tác
scanByContact	String	N	Liên hệ nhân viên thao tác
weight	Float	N	Trọng lượng (gram hoặc kg)
abnormalPieceCode	String	N	Mã lỗi (nếu có)
abnormalPieceName	String	N	Mô tả lỗi (nếu có)
pictureUrl	Array<String>	N
	Link hình ảnh ký nhận (nếu có)
finishTypeName	String	N	Loại kết thúc đơn (nếu có, ví dụ: "Mất hàng")
waybillId	String	N	ID nội bộ của vận đơn trong hệ thống J&T
Lưu ý: Các thông tin liên hệ sẽ được mask dạng (0702****110) trên môi trường Demo, nhưng sexc hiển thị đầy đủ trên môi trường Production.
Giá trị scanTypeCode phổ biến
Code	Ý nghĩa	Mô tả
103	Order Placed	Đặt hàng
104	Pickup Failure	Lấy hàng thất bại
105	Cancel Order	Hủy đơn
106	Picked Up	Nhận hàng
109	Departure	Quét mã gửi hàng
110	Arrival	Quét hàng đến
112	On Delivery	Quét phát hàng
113	Delivered	Giao thành công
116	Returning	Đang chuyển hoàn
117	Returned Sign	Đã chuyển hoàn
118	Delivery Problem	Quét kiện vấn đề
120	Return Problem	退件问题件
121	FINISH
	Kết thúc - là hổng biết cái đơn đó đi đâu - chỉ do CS xử lý

Ví dụ dữ liệu thực tế (đã giải mã)
1. scanTypeCode = 103 (Đặt hàng)
{
  "billCode": "802400637012",
  "details": [
    {
      "scanTime": "2025-10-30",
      "scanTypeCode": 103,
      "scanTypeName": "下单",
      "waybillId": "802400637012",
      "weight": 1
    }
  ]
}

2. scanTypeCode = 106 (Nhận hàng)
{
  "billCode": "802400637012",
  "details": [
    {
      "scanByCode": "0848886666",
      "scanByContact": "0896***036",
      "scanByName": "Éc Éc",
      "scanNetworkArea": "Phường Đa Kao-028QQ106",
      "scanNetworkCity": "Quận 1",
      "scanNetworkCode": "028A02",
      "scanNetworkContact": "012***6789",
      "scanNetworkName": "(HCM) Mai Thị Lựu",
      "scanNetworkProvince": "Hồ Chí Minh",
      "scanTime": "2025-10-30T10:06:44",
      "scanTypeCode": 106,
      "scanTypeName": "快件揽收",
      "waybillId": "802400637012",
      "weight": 1.0
    }
  ]
}

3. scanTypeCode = 118 (Kiện vấn đề)
{
  "billCode": "802400637012",
  "details": [
    {
      "abnormalPieceCode": "PTWTJ09",
      "abnormalPieceName": "Không liên lạc được Khách hàng/khóa máy AB",
      "scanByCode": "0848886666",
      "scanByContact": "08**66036",
      "scanByName": "Éc Éc",
      "scanNetworkArea": "Phường Đa Kao-028QQ106",
      "scanNetworkCity": "Quận 1",
      "scanNetworkCode": "028A02",
      "scanNetworkContact": "012***6789",
      "scanNetworkName": "(HCM) Mai Thị Lựu",
      "scanNetworkProvince": "Hồ Chí Minh",
      "scanTime": "2025-10-30T10:12:39",
      "scanTypeCode": 118,
      "scanTypeName": "派件问题件",
      "waybillId": "802400637012"
    }
  ]
}

Phản hồi (Response)
Server của bạn PHẢI trả về response theo định dạng JSON:
Trường	Kiểu	Bắt buộc	Mô tả
code	String(10)	Y	1 = success, các giá trị khác = fail
msg	String(100)	Y	Mô tả trạng thái
data	String	Y	Có thể null

Ví dụ Response thành công:
{
  "code": "1",
  "msg": "success", 
  "data": null
}

Ví dụ Response thất bại:
{
  "code": "0",
  "msg": "Invalid data format",
  "data": null
}

Lưu ý quan trọng
Critical Notes
1.	Decode bắt buộc: Dữ liệu trong bizContent được Unicode encode để tránh lỗi ký tự đặc biệt (tiếng Trung, tiếng Việt có dấu). **Bắt buộc phải decode rồi parse JSON**.
2.	Response format: Nếu server không phản hồi đúng cấu trúc JSON, hệ thống sẽ hiểu là thất bại.
3.	Tất cả webhook từ J&T đều tuân theo quy tắc encode này.

Security & Validation
1. Tại sao cần xác thực `digest`?
Vì Webhook là một API mở (public endpoint) trên server của bạn, bất kỳ ai biết URL này đều có thể gửi request giả mạo J&T để cập nhật sai trạng thái đơn hàng (ví dụ: giả mạo trạng thái "Đã giao hàng"). Để ngăn chặn điều này, J&T luôn đính kèm chữ ký điện tử tên là `digest` (hoặc `data_digest`) trong Header của mỗi request webhook. Bạn bắt buộc phải kiểm tra chữ ký này để đảm bảo request thực sự được gửi từ J&T Express.

2. Cách xác thực `digest` như thế nào?
Bạn sẽ tự tính toán một chữ ký từ dữ liệu nhận được, sau đó đem so sánh với digest trong Header do J&T gửi qua. Nếu giống nhau thì hợp lệ.
Công thức tính toán:
Tham khảo ở: 1. OPEN API _ Hướng dẫn Xác thực (Authentication) API
•	Validate cấu trúc JSON trước khi xử lý logic nghiệp vụ.
•	Log lại toàn bộ payload và header của webhook để debug và audit sau này.
•	Implement idempotency (xử lý tránh trùng lặp) dựa vào txlogisticId hoặc billCode để tránh việc update trạng thái nhiều lần nếu J&T gọi lại webhook.

