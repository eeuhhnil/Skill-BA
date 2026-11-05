Dịch vụ đơn hàng
Tạo đơn
Mô tả kết nối

Khách hàng đã kí hợp đồng có thể kết nối qua tài liệu API này

Thông tin API

Địa chỉ UAT ：https://demoopenapi.jtexpress.vn/webopenplatformapi/api/order/addOrder

Production：https://ylopenapi.jtexpress.vn/webopenplatformapi/api/order/addOrder

Địa chỉ UAT apiAccount：669375073659916329

TestprivateKey：6e93e0d4344e47f0a4af7e4e75af955e

Cách thức：POST

Loại số liệu：X-WWW-FORM-URLENCODED

Loại Respond：JSON

Mô tả tham số

Headers
apiAccount
Number
Y
apiAccount trong Quản lý ứng dụng
digest
String
Y
Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp
Number
Y
Thời gian, ms
Múi giờ : UTC+7
Request
bizContent
String
Y
Thông số nghiệp vụ
Param trong Thông số nghiệp vụ chuyển thành chuỗi Json
Thông số nghiệp vụ
customerCode
String(30)
Y
084LC02000
Mã khách hàng( Bưu cục hợp tác với khách hàng cung cấp)
password
String
Y
Mật khẩu: H5CD3zE6
Mật khẩu xác thực (Tham khảo ở Hướng dẫn xác thực)
txlogisticId
String
Y
TESTID000001
Mã đơn đặt khách hàng
Không được trùng lặp
orderType
int
Y
1
Loại đơn đặt, default : 1
1: Đơn bình thường
2: Đơn chuyển hoàn
selfAddress
int
N
0: Sử dụng địa chỉ của J&T
1: Sử dụng địa chỉ hành chính quốc gia, tham khảo ở link https://danhmuchanhchinh.gso.gov.vn/
Phương thức đẩy địa chỉ
serviceType
int
Y
1
Loại dịch vụ
1: Pickup
6: Drop off
payType
String
Y
PP_PM
Phương thức thanh toán:

PP_PM：Thanh toán cuối tháng

PP_CASH：Người gửi thanh toán

CC_CASH：Người nhận thanh toán

productType
String
Y
EXPRESS
Dịch vụ:

Truyền 1 trong các giá trị : EXPRESS 、FAST、SUPER

goodsType
String
Y
bm000001
Loại hàng hóa, đẩy mã
bm000001- Document
bm000010-Goods
bm000011-Fresh
partSign
String(1)
N
Loại ký nhận
1: Ký nhận thành công 1 phần, một phần đơn hàng được hoàn về định dạng {billcode-001}
0: Ký nhận toàn bộ đơn hàng
deliveryType
int
Y
Loại phát hàng
1: Phát bình thường
2: Khách hàng tự đến lấy
isExchange
string
N
1
1: Đã giao thành công và thu về đơn hàng đổi trả
0: Chưa giao thành công và chưa thu về đơn hàng đổi trả (mặc định)
isCallBeforeReturn
int(4)
N
1
Liên hệ điện thoại với người gửi trước khi hoàn hàng
0: Không kích hoạt dịch vụ này
1: Sau khi giao hàng thất bại, liên hệ với người gửi để xác nhận trước khi hoàn hàng
stayWarehouseDays
int(4)
N
2
Số ngày cho phép lưu kho thêm trước khi chuyển hoàn, tối đa là 7 ngày.
Mỗi ngày lưu kho thực tế có phí là +2.000VNĐ. Trước đó có 3 ngày lưu kho miễn phí theo quy định vận hành.
sender
Object
Y
Thông tin người gửi
name
String(40)
Y
Tên người gửi
mobile
String(30)
Y
Số điện thoại người gửi
prov
String(40)
Y
Tỉnh gửi
city
String(40)
N
Quận, thành phố gửi
Địa chỉ 2 cấp hành chính mới không cần điền trường này, có thể để là null.
area
String(40)
Y
Phường xã gửi
address
String(250)
Y
Địa chỉ chi tiết người gửi
brandname
String(5)
N
SF
Trường mở rộng dùng để nhập tên viết tắt thương hiệu của người gửi.
Ví dụ: SS, OPPO, SF, FUTA, CPS, v.v.
receiver
Object
Y
Thông tin người nhận
name
String(40)
Y
Tên người nhận
mobile
String(30)
Y
Điện thoại của người nhận
prov
String(40)
Y
Tỉnh người nhận
city
String(40)
N
Quận, thành phố người nhận
Địa chỉ 2 cấp hành chính mới không cần điền trường này, có thể để là null.
area
String(40)
Y
Phường xã nhận
address
String(250)
Y
Địa chỉ chi tiết người nhận
companyname
String(25)
N
DIENMAYXANH
Tên cửa hàng nhận hàng, được hiển thị trên vận đơn để xác định chính xác cửa hàng cần giao hàng đến.
Độ dài lý tưởng để hiển thị trên vận đơn là 25 ký tự. Khi in vận đơn, các ký tự vượt quá giới hạn này sẽ bị cắt bớt.
courierReceipt
Object
N
Thông tin để chuyển hoàn phiếu ký nhận thành công về cho người gửi.
name
String(40)
Y
Tên người nhận phiếu ký nhận
mobile
String(30)
Y
Số điện thoại người nhận phiếu ký nhận
prov
String(40)
Y
Tỉnh của người nhận phiếu ký nhận
city
String(40)
N
Thành phố của người nhận phiếu ký nhận
Địa chỉ 2 cấp hành chính mới không cần điền trường này, có thể để là null.
area
String(40)
Y
Quận/huyện của người nhận phiếu ký nhận
address
String(250)
Y
Địa chỉ chi tiết của người nhận phiếu ký nhận
items
Array
N
Thông tin hàng hóa
itemName
String(500)
Y
Tên sản phẩm
englishName
String(100)
Y
Tên tiếng anh
number
String(20)
Y
Số kiện
itemValue
String(10)
Y
Đơn giá sản phẩm, tiền tệ VND
weight
String(80)
N
Tổng trọng lượng của gói hàng
Mặc định kg
0.01kg ≤ weight≤ 999.00kg
packageInfo
Object
Y
Thông tin đơn hàng
weight
String(80)
Y
0.01kg
Tổng trọng lượng của gói hàng
Mặc định kg
0.01kg ≤ weight≤ 999.00kg
height
String(20)
N
50cm
Đơn vị: cm
1.00cm≤height≤180.00cm
length
String(20)
N
50cm
Đơn vị: cm
1.00cm≤length≤320.00cm
width
String(20)
N
50cm
Đơn vị: cm
1.00cm≤width≤100.00cm
volume
String(20)
N
0.01kg
Trọng lượng thể tích= dài*rộng*cao/6000
Làm tròn hai số thập phân
sendStartTime
String
N
Suggest Pick Up start time
24 Hour :yyyy-MM-dd HH:mm:ss
Thời gian sớm nhất có thể pickup
sendEndTime
String
N
Suggest Pick Up end time
24 Hour :yyyy-MM-dd HH:mm:ss
Thời gian pickup trễ nhất
isInsured
int
Y
0
1
Có cần khai giá hay không
goodsValue
double
Y
Giá trị khai giá hàng hóa: 0 VND <= goodsValue <= 30.000.000 VND.
Phí khai giá sẽ phát sinh, thông thường là 1% theo hợp đồng.
Chỉ có giá trị bồi thường khi "isInsured": 1.
codMoney
String(20)
N
Giá trị COD
transportType
String(20)
N
Phương thức vận chuyển, mặc định EXPRESS
remark
String(200)
N
Ghi chú
- Nội dung đồng kiểm, nhắn gửi đến khách hàng hoặc shipper có thể note vào trường này
- Nếu đơn hàng đổi trả "isExchange=1", bắt buộc nhập ghi chú nội dung đơn hàng được đổi trả
childOrders
Array
N
Mỗi phần tử trong mảng tương ứng với một đơn hàng con.
Số lượng phần tử trong mảng childOrders phải nhỏ hơn 999.
txlogisticId
String
N
订单002
Mã đơn hàng của khách hàng đối với đơn hàng con.
Không được trùng lặp.
weight
String(80)
Y
0.01千克
Đơn vị：kg
0.01kg ≤ weight ≤ 999.00kg
height
String(20)
N
50
Đơn vị: cm
1.00cm≤height≤180.00cm
length
String(20)
N
50
Đơn vị: cm
1.00cm≤length≤320.00cm
width
String(20)
N
50
Đơn vị: cm
1.00cm≤width≤100.00cm
items
Array
N
Thông tin sản phẩm
itemName
String(500)
Y
3xThùng 5 lốc sữa đặc
Tên tiêu chuẩn của hàng hóa
Vẫn cho phép lưu khi nội dung nhập vào quá dài, nhưng hệ thống sẽ tự động cắt bớt nội dung tại ký tự thứ 500.
englishName
String(100)
Y
3xBox of 5 packs of condensed milk
Tên tiếng Anh của hàng hóa
Dù nhập nội dung vượt quá giới hạn, hệ thống vẫn cho phép lưu, nhưng sẽ tự động cắt bớt nội dung tại ký tự thứ 100.
number
String(20)
Y
3
Số kiện
goodsValue
double
N
500000
Giá trị hàng hóa khai báo của các đơn hàng con chỉ được sử dụng làm căn cứ tham khảo khi phát sinh bồi thường.
Tổng giá trị hàng hóa khai báo của tất cả các đơn hàng con phải nhỏ hơn hoặc bằng goodsValue của đơn hàng cha.
Mô tả Output

Respond
code
String(10)
Y
1
1: success Các loại respond khác đều thất bại, chuỗi trả về trong msg trả về nguyên nhân cụ thể
msg
String(100)
Y
success
Thông tin respond
data
Object
Y
Tham số nghiệp vụ
billCode
String(20)
N
Mã vận đơn
txlogisticId
String(20)
Y
Mã đơn hàng riêng
sortLine
String(20)
Y
Mã 3 đoạn
codFee
BigDecimal
N
Phí thu hộ COD
Tiền tệ: VND
0 <= COD <= 30.000.000
insuranceFee
BigDecimal
Y
Phí khai giá
Tiền tệ: VND
inquiryFee
BigDecimal
Y
Tổng vận phí (Đã bao gồm phí bảo hiểm)
Tiền tệ: VND
billCodes
Array
N
返回的一票多件信息运单号信息，包含主子单号。
Mã vận đơn đơn Mẹ: JT000012-1/3
Mã vận đơn đơn con: JT000012-2/3, JT000012-3/3
Ví dụ request

Ví dụ requestcURL
Sao chép
{
"customerCode":"024E000014"
"txlogisticId":"12345644555553389101"
"productType":"EXPRESS"
"orderType":"1"
"serviceType":"1"
"deliveryType":"1"
"selfAddress":0
"sender":{
"name":"zhan"
"mobile":"02323232323"
"prov":"Hồ Chí Minh"
"city":"Quận 1"
"area":"Phường Nguyễn Thái Bình-028QQ107"
"address":"test"
"brandname":"SF"
}
"receiver":{
"name":"ffff"
"mobile":"0378456963"
"prov":"Hồ Chí Minh"
"city":"Quận 1"
"area":"Phường Nguyễn Thái Bình-028QQ107"
"address":"test"
"companyname":"DIENMAYXANH"
}
"payType":"PP_CASH"
"goodsType":"bm000010"
"goodsValue":"20000"
"codMoney":"20000"
"remark":"123"
"password":"AF798EA591C460FC633D4567EC88E3FB"
"packageInfo":{
"weight":"3"
"length":10
"width":10
"height":10
"volume":"10"
}
"itemsValue":"1000"
"totalQuantity":1
"items":[
{
"itemName":"goodsName-test"
"englishName":"Test"
"number":"1"
"itemValue":20
}
]
"childOrders":[
{
"txlogisticId":"订单002"
"weight":"0.01"
"height":"50"
"length":"50"
"width":"50"
"items":[
{
"itemName":"3xThùng 5 lốc sữa đặc"
"englishName":"3xBox of 5 packs of condensed milk"
"number":"3"
"goodsValue":500000
}
]
}
]
}
Ví dụ Respond

Sao chép
{
"code":"1"
"msg":"success"
"data":{
"txlogisticId":"123456789101"
"billCode":"802400616352"
"sortLine":"800-028A04-"
"inquiryFee":15
"codFee":0
"insuranceFee":0
"billCodes":[
"JT000012-1/3"
"JT000012-2/3"
"JT000012-3/3"
]
}
}
Hủy đơn
Mô tả kết nối

Hủy đơn chưa pickup sau khi đã tạo

Thông tin API

Địa chỉ UAT ：https://demoopenapi.jtexpress.vn/webopenplatformapi/api/order/cancelOrder

Production：https://ylopenapi.jtexpress.vn/webopenplatformapi/api/order/cancelOrder

Địa chỉ UAT apiAccount：669375073659916329

TestprivateKey：6e93e0d4344e47f0a4af7e4e75af955e

Cách thức：POST

Loại số liệu：X-WWW-FORM-URLENCODED

Loại Respond：JSON

Mô tả tham số

Headers
apiAccount
Number
Y
apiAccount trong Quản lý ứng dụng
digest
String
Y
Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp
Number
Y
Thời gian, ms
Múi giờ : UTC+7
Request
bizContent
String
Y
Thông số nghiệp vụ
Param trong Thông số nghiệp vụ chuyển thành chuỗi Json
Thông số nghiệp vụ
customerCode
String(30)
Y
084LC02000
Mã khách hàng( Bưu cục hợp tác với khách hàng cung cấp)
password
String
Y
Mật khẩu: H5CD3zE6
Mật khẩu xác thực (Tham khảo ở Hướng dẫn xác thực)
txlogisticId
String
Y
TESTID000001
Mã đơn đặt khách hàng
Không được trùng lặp
billCode
String
N
Mã vận đơn
reason
String
Y
Nguyên nhân hủy
Mô tả Output

Respond
code
String(10)
Y
1
1: success Các loại respond khác đều thất bại, chuỗi trả về trong msg trả về nguyên nhân cụ thể
msg
String(100)
Y
success
Thông tin respond
data
Object
Y
Tham số nghiệp vụ
billCode
String(20)
N
Mã vận đơn
txlogisticId
String(20)
Y
Mã đơn hàng riêng
Ví dụ request

Ví dụ requestcURL
Sao chép
{
"customerCode":"084LC00010"
"password":"123456"
"txlogisticId":"JTVN991344789470"
"reason":"测试取消接口"
}
Ví dụ Respond

Sao chép
{
"code":"1"
"msg":"success"
"data":{
"txlogisticId":"JTVN991344789470"
"billCode":"JTVN991344789470"
}
}

Check phí
API check phí

Mô tả kết nối

Hỗ trợ khách hàng check phí vận chuyển lúc tạo đơn

Thông tin API

Địa chỉ UAT ：https://demoopenapi.jtexpress.vn/webopenplatformapi/api/spmComCost/getComCost

Production：https://ylopenapi.jtexpress.vn/webopenplatformapi/api/spmComCost/getComCost

Địa chỉ UAT apiAccount：669375073659916329

TestprivateKey：6e93e0d4344e47f0a4af7e4e75af955e

Cách thức：POST

Loại số liệu：X-WWW-FORM-URLENCODED

Loại Respond：JSON

Mô tả tham số

Headers
apiAccount
Number
Y
apiAccount trong Quản lý ứng dụng
digest
String
Y
Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp
Number
Y
Thời gian, ms
Múi giờ : UTC+7
Request
bizContent
String
Y
Thông số nghiệp vụ
Param trong Thông số nghiệp vụ chuyển thành chuỗi Json
Thông số nghiệp vụ
customerCode
String(30)
Y
084LC02000
Mã khách hàng( Bưu cục hợp tác với khách hàng cung cấp)
password
String
Y
Mật khẩu: H5CD3zE6
Mật khẩu xác thực (Tham khảo ở Hướng dẫn xác thực)
weight
BigDecimal
Y
Trọng lượng, đơn vị kg
selfAddress
int
N
0: Sử dụng địa chỉ của J&T
1: Sử dụng địa chỉ hành chính quốc gia, tham khảo ở link https://danhmuchanhchinh.gso.gov.vn/
Phương thức đẩy địa chỉ
isInsured
int
Y
0
1
Có cần khai giá hay không
goodsValue
double
Y
Giá trị vật phẩm, 0 VND ≤ goodsValue ≤ 30,000,000 VND
Phí khai giá sẽ phát sinh, thông thường là 1% theo hợp đồng.
Chỉ có giá trị bồi thường khi "isInsured": 1.
codMoney
String(20)
N
Giá trị COD
length
String(20)
N
50cm
Đơn vị: cm
1.00cm≤length≤320.00cm
width
String(20)
N
50cm
Đơn vị: cm
1.00cm≤width≤100.00cm
height
String(20)
N
50cm
Đơn vị: cm
1.00cm≤height≤180.00cm
goodsType
String
Y
Loại hàng hóa, đẩy mã
bm000001- Document
bm000010-Goods
bm000011-Fresh
productType
String
Y
Dịch vụ:

Default: EXPRESS

sender
Object
Y
Thông tin người gửi
prov
String(40)
Y
Tỉnh gửi
city
String(40)
N
Quận, thành phố gửi
Địa chỉ 2 cấp hành chính mới không cần điền trường này, có thể để là null.
area
String(40)
Y
Phường xã gửi
receiver
Object
Y
Thông tin người nhận
prov
String(40)
Y
Tỉnh người nhận
city
String(40)
N
Quận, thành phố người nhận
Địa chỉ 2 cấp hành chính mới không cần điền trường này, có thể để là null.
area
String(40)
Y
Phường xã nhận
Mô tả Output

Respond
code
String(10)
Y
1
1: success Các loại respond khác đều thất bại, chuỗi trả về trong msg trả về nguyên nhân cụ thể
msg
String(100)
Y
success
Thông tin respond
data
Object
Y
Tham số nghiệp vụ
price
String(40)
Y
TC sau CK trước VAT
Tiền tệ: VND
codfee
String(20)
Y
Phí thu hộ COD
Tiền tệ: VND
insurancefee
String(20)
Y
Phí khai giá
Tiền tệ: VND
Ví dụ request

Ví dụ requestcURL
Sao chép
{
"customerCode":"LC00001113"
"password":"123456"
"weight":10
"productType":"1"
"goodsType":"bm000010"
"goodsValue":500
"codMoney":500
"sender":{
"prov":"Hồ Chí Minh"
"city":"Quận 1"
"area":"Phường Bến Nghé-028QQ101"
}
"receiver":{
"prov":"Hà Nội"
"city":"Huyện Mê Linh"
"area":"Thị trấn Chi Đông-024HML01"
}
}
Ví dụ Respond

Sao chép
{
"code":"1"
"msg":"success"
"data":{
"price":100000
"codFee":0
"insuranceFee":5
}
}
Dịch vụ bill
In vận đơn

Mô tả kết nối

In đơn thông qua mã đơn hàng

Thông tin API

Địa chỉ UAT ：https://demoopenapi.jtexpress.vn/webopenplatformapi/api/order/printOrder

Production：https://ylopenapi.jtexpress.vn/webopenplatformapi/api/order/printOrder

Địa chỉ UAT apiAccount：669375073659916329

TestprivateKey：6e93e0d4344e47f0a4af7e4e75af955e

Cách thức：POST

Loại số liệu：X-WWW-FORM-URLENCODED

Loại Respond：JSON

Mô tả tham số

Headers
apiAccount
Number
Y
apiAccount trong Quản lý ứng dụng
digest
String
Y
Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp
Number
Y
Thời gian, ms
Múi giờ : UTC+7
Request
bizContent
String
Y
Thông số nghiệp vụ
Param trong Thông số nghiệp vụ chuyển thành chuỗi Json
Thông số nghiệp vụ
customerCode
String(30)
Y
084LC02000
Mã khách hàng( Bưu cục hợp tác với khách hàng cung cấp)
password
String
Y
Mật khẩu: H5CD3zE6
Mật khẩu xác thực (Tham khảo ở Hướng dẫn xác thực)
templateSize
String
N
A4
A7: 75 x 100 mm
A6: 100 x 150 mm
A5: 148 x 210 mm
A4: 210 x 297 mm
K80: 74 x 80 mm (Mặc định)

子母件专用面单
A7M: 75 x 100 mm
A6M: 100 x 150 mm
A5M: 148 x 210 mm
A4M: 210 x 297 mm
K80M: 74 x 80 mm
txlogisticId
String
Y
TESTID000001
Mã đơn đặt khách hàng
Không được trùng lặp
subBillCodes
Array
N
如需指定打印一票多件特定子单，此字段传子单号
Mô tả Output

Respond
code
String(10)
Y
1
1: success Các loại respond khác đều thất bại, chuỗi trả về trong msg trả về nguyên nhân cụ thể
msg
String(100)
Y
success
Thông tin respond
data
Object
Y
Tham số nghiệp vụ
billCode
String(20)
N
Mã vận đơn
txlogisticId
String(20)
Y
Mã đơn hàng riêng
base64EncodeContent
String
Y
Thông tin trong base64
urlContent
String(200)
N
一票多件主子单面单图片链接，PDF格式
返回全部主单、子单图片链接
若一票多件，面单数据只返回urlContent
Ví dụ request

Ví dụ requestcURL
Sao chép
{
"customerCode":"LC00001113"
"password":"123456"
"txlogisticId":"88444113455554442433771"
"subBillCodes":[
"871000023848-2/3"
"871000023848-3/3"
]
}
Ví dụ Respond

Sao chép
{
"code":"1"
"msg":"success"
"data":{
"txlogisticId":"88444113455554442433771"
"billCode":"871000023848"
"base64EncodeContent":"base64文件内容"
"urlContent":"https://demoopenapi.jtexpress.vn/waybill/JT000012.pdf"
}
}
In hàng loạt
Mô tả kết nối

Dùng để in đơn hàng loạt từ mã khách hàng

Thông tin API

Địa chỉ UAT ：https://demoopenapi.jtexpress.vn/webopenplatformapi/api/print/printOrders

Production：https://ylopenapi.jtexpress.vn/webopenplatformapi/api/print/printOrders

Địa chỉ UAT apiAccount：669375073659916329

TestprivateKey：6e93e0d4344e47f0a4af7e4e75af955e

Cách thức：POST

Loại số liệu：X-WWW-FORM-URLENCODED

Loại Respond：JSON

Mô tả tham số

Headers
apiAccount
Number
Y
apiAccount trong Quản lý ứng dụng
digest
String
Y
Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp
Number
Y
Thời gian, ms
Múi giờ : UTC+7
Request
bizContent
String
Y
Thông số nghiệp vụ
Param trong Thông số nghiệp vụ chuyển thành chuỗi Json
Thông số nghiệp vụ
customerCode
String(30)
Y
084LC02000
Mã khách hàng( Bưu cục hợp tác với khách hàng cung cấp)
password
String
Y
Mật khẩu: H5CD3zE6
Mật khẩu xác thực (Tham khảo ở Hướng dẫn xác thực)
templateSize
String
N
A4
A7: 75 x 100 mm
A6: 100 x 150 mm
A5: 148 x 210 mm
A4: 210 x 297 mm
K80: 74 x 80 mm (Mặc định)

子母件专用面单
A7M: 75 x 100 mm
A6M: 100 x 150 mm
A5M: 148 x 210 mm
A4M: 210 x 297 mm
K80M: 74 x 80 mm
txlogisticIds
List<String>
Y
["TESTID000001","TESTID000002"……]
Mã đơn đặt khách hàng, maximum 200 đơn
Mô tả Output

Respond
code
String(10)
Y
1
1: success Các loại respond khác đều thất bại, chuỗi trả về trong msg trả về nguyên nhân cụ thể
msg
String(100)
Y
success
Thông tin respond
data
String
Y
Đường dẫn PDF mẫu bill
Ví dụ request

Ví dụ requestcURL
Sao chép
{
"customerCode":"LC00001113"
"password":"AAA8AFE0F892CDBC1739EFD7E66DA38D"
"txlogisticIds":[
"CUSTOMER_ORDER_ID"
"VN254561057995JU"
"VN24061616208344U"
"VN24061820409322U"
"VN24061422688187U"
"25051265437428"
"VN24061359928838U"
"VN24061646512620U"
"VN24061368964508U"
"VN24061139151750U"
"VN24061233322483U"
"VN24061819009605U"
"VN24061410646657U"
]
}
Ví dụ Respond

Sao chép
{
"code":"1"
"msg":"success"
"data":"https://uat-jmsvn-file.jtexpress.vn/osb1del/RMI-IIOP/__future__/20250519/704ece3a75414ae4949d3e3766cd2d01.pdf?Expires=1747721072&OSSAccessKeyId=LTAI5tCsiaRyqcSSsHS8yToe&Signature=tJzlJh%2FhsOKJygjdd7oZnL10%2BkU%3D&response-content-type=%2A%2F%2A"
}
Hành trình vận chuyển
Mô tả kết nối

Tra thông tin hành trình đơn hàng

Thông tin API

Địa chỉ UAT ：https://demoopenapi.jtexpress.vn/webopenplatformapi/api/logistics/trace

Production：https://ylopenapi.jtexpress.vn/webopenplatformapi/api/logistics/trace

Địa chỉ UAT apiAccount：669375073659916329

TestprivateKey：6e93e0d4344e47f0a4af7e4e75af955e

Cách thức：POST

Loại số liệu：X-WWW-FORM-URLENCODED

Loại Respond：JSON

Mô tả tham số

Headers
apiAccount
Number
Y
apiAccount trong Quản lý ứng dụng
digest
String
Y
Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp
Number
Y
Thời gian, ms
Múi giờ : UTC+7
Request
bizContent
String
Y
Thông số nghiệp vụ
Param trong Thông số nghiệp vụ chuyển thành chuỗi Json
Thông số nghiệp vụ
customerCode
String(30)
Y
084LC02000
Mã khách hàng( Bưu cục hợp tác với khách hàng cung cấp)
password
String
Y
Mật khẩu: H5CD3zE6
Mật khẩu xác thực (Tham khảo ở Hướng dẫn xác thực)
txlogisticId
String
Y
TESTID000001
Mã đơn đặt khách hàng
Không được trùng lặp
billcodes
String(500)
Y
Mã vận đơn
Hỗ trợ tra cứu tối đa 30 đơn, mỗi đơn đẩy cách nhau bởi dấu phẩy
如需查询子单轨迹，传子单的运单号billCode
主子单轨迹分开查询，不会同时回传
Mô tả Output

Respond
code
String(10)
Y
1
success or fail
1: success Các loại respond khác đều thất bại, chuỗi trả về trong msg trả về nguyên nhân cụ thể
msg
String(100)
Y
success
Thông tin respond
data
Object
Y
Tham số nghiệp vụ
billCode
String(30)
Y
Mã vận đơn
details
Object | Array
Y
Chi tiết hành trình
scanTime
String
Y
Thời gian thao tác
desc
String
Y
Mô tả hành trình
scanTypeCode
int
Y
106 Picked up Nhận hàng
Picked Up(106,"Nhận hàng"),
Departure(109, "Gửi hàng"),
Arrival(110, "Hàng đến"),
On Delivery(112, "Quét phát hàng"),
Delivered(113, "Ký nhận CPN")
Returning(116, "Đang chuyển hoàn")
Returned Sign(117, "Ký nhận chuyển hoàn")
Delivery Problem(118, "Kiện vấn đề phát hàng ")
Return Problem(120, "Kiện vấn đề chuyển hoàn ")
scanTypeName
String
Y
Loại thao tác
scanNetworkName
String
Y
Trạm thao tác
scanNetworkId
String
Y
ID Bưu cục
staffName
String
Y
Tên nhân viên
staffContact
String
N
Thông tin liên hệ nhân viên
scanNetworkContact
String
N
Liên hệ Bưu cục
scanNetworkProvince
String
Y
Tỉnh của Bưu cục
scanNetworkCity
String
Y
Thành phố Bưu cục
scanNetworkArea
String
Y
Phường, xã Bưu cục
pictureUrl
Array
N
Hình ảnh thao tác
weight
String(80)
N
0.01
Trọng lượng tính cước cuối cùng. Đơn vị: kg
Ví dụ request

Ví dụ requestcURL
Sao chép
{
"billCodes":"842800765741"
"txlogisticId":""
"customerCode":"024E000014"
"password":"FbuEF5bDUc65+TN0HxnO+g=="
}
Ví dụ Respond

Sao chép
{
"code":"1"
"msg":"success"
"data":[
{
"billCode":"842800765741"
"details":[
{
"scanTime":"2024-06-05 15:57:04"
"desc":"Kiện hàng đã được ký, người nhận là【】，BC phát【(HCM) Mai Thị Lựu】，Nhân viên phát kiện là【028A0261374-Huỳnh Bửu Nhi(+84903145363)】"
"scanTypeCode":100
"scanTypeName":"Ký nhận"
"scanNetworkName":"(HCM) Mai Thị Lựu"
"scanNetworkId":7860
"staffName":"Huỳnh Bửu Nhi"
"staffContact":"+84903145363"
"scanNetworkProvince":"Hồ Chí Minh"
"scanNetworkCity":"Quận 1"
"scanNetworkArea":"Phường Đa Kao-028QQ106"
"pictureUrl":[]
}
{
"scanTime":"2024-06-05 15:56:43"
"desc":"【(HCM) Mai Thị Lựu】nhân viên phát hàng【028A0261374-Huỳnh Bửu Nhi(02873081088-1067)】đang phát hàng, nhân viên thao tác【028A0261374-Huỳnh Bửu Nhi】"
"scanTypeCode":94
Truy vấn lộ trình

Webhook
Mô tả kết nối

Sau khi khách hàng cung cấp địa chỉ webhook, thông tin hành trình đơn hàng liên quan sẽ được cập nhật kịp thời đến địa chỉ webhook này

Thông tin API

URL: Nhà phát triển cung cấp địa chỉ url webhook , vui lòng set respond như trong tài liệu

Cách thức：POST

Loại số liệu：X-WWW-FORM-URLENCODED

Loại Respond：JSON

Mô tả tham số

Headers
apiAccount
Number
Y
apiAccount trong Quản lý ứng dụng
digest
String
Y
Vui lòng xem cách mã hóa ở Hướng dẫn xác thực
timestamp
Number
Y
Thời gian, ms
Múi giờ : UTC+7
Request
bizContent
String
Y
Thông số nghiệp vụ
Param trong Thông số nghiệp vụ chuyển thành chuỗi Json
Thông số nghiệp vụ
billCode
String(30)
Y
Mã vận đơn
txlogisticId
String
Y
Mã đơn hàng riêng
details
Object | Array
Y
Chi tiết hành trình
scanTime
String
Y
Thời gian thao tác
desc
String
Y
Mô tả hành trình
scanTypeCode
int
Y
106 Picked up Nhận hàng
Order Placed(103,"Đặt hàng"),
Pickup Failure(104,"Lấy hàng thất bại"),
Cancel Order(105,"Hủy đơn"),
Picked Up(106,"Nhận hàng"),
Departure(109, "Gửi hàng"),
Arrival(110, "Hàng đến"),
On Delivery(112, "Quét phát hàng"),
Delivered(113, "Ký nhận CPN")
Returning(116, "Đang chuyển hoàn")
Returned Sign(117, "Ký nhận chuyển hoàn")
Delivery Problem(118, "Kiện vấn đề phát hàng ")
Return Problem(120, "Kiện vấn đề chuyển hoàn ")
FINISH(121, "Kết thúc")
scanTypeName
String
Y
Loại thao tác
reason
String
N
Nguyên nhân phát hàng thất bại
scanNetworkName
String
Y
Trạm thao tác
scanNetworkId
String
Y
ID Bưu cục
staffName
String
Y
Tên nhân viên
staffContact
String
N
Thông tin liên hệ nhân viên
scanNetworkContact
String
N
Liên hệ Bưu cục
scanNetworkProvince
String
Y
Tỉnh của Bưu cục
scanNetworkCity
String
Y
Thành phố Bưu cục
scanNetworkArea
String
Y
Phường, xã Bưu cục
sigPicUrl
partSign
String(1)
N
Loại ký nhận
1: Ký nhận thành công 1 phần, một phần đơn hàng được hoàn về định dạng {billcode-001}
0: Ký nhận toàn bộ đơn hàng
isExchange
string
N
1
1: Đã giao thành công và thu về đơn hàng đổi trả
0: Chưa giao thành công và chưa thu về đơn hàng đổi trả (mặc định)
weight
String(80)
N
0.01
Trọng lượng tính cước cuối cùng. Đơn vị: kg
Mô tả Output

Respond
code
String(10)
Y
1
success or fail
1: success Các loại respond khác đều thất bại, chuỗi trả về trong msg trả về nguyên nhân cụ thể
msg
String(100)
Y
success
Thông tin respond
data
String
Y
Ví dụ request

Ví dụ request
Sao chép
{
"billCode":"801100195141"
"details":[
{
"scanByCode":"0848881999"
"scanByContact":"15225714573"
"scanByName":"小钱"
"scanNetworkArea":"Phường Nguyễn Thái Bình-028QQ107"
"scanNetworkCity":"Quận 1"
"scanNetworkCode":"084888"
"scanNetworkContact":"000101010"
"scanNetworkName":"TEST-888"
"scanNetworkProvince":"Hồ Chí Minh"
"scanTime":"2024-06-21T13:23:56"
"scanTypeCode":10
"scanTypeName":"快件揽收"
"waybillId":"801100195141"
"weight":666.66
}
]
}
Ví dụ Respond

Sao chép
{
"code":"1"
"msg":"success"
"data":null
}
Mã lỗi
Mã lỗi
Mã lỗi
1
Thành công
145003052
digest không được trống!
145003051
Api Account không được trống!
145003053
Timestamp đang bị trống!
145003010
API account không tồn tại.
145003050
Tham số không hợp lệ
145003030
Xác minh chữ ký trong headers thất bại.
145003012
Tài khoản API không có quyền truy cập giao diện API.
999011010
Khách hàng không tồn tại
999011020
Khách hàng đã bị vô hiệu hóa.
999011030
Khách hàng bị khóa.
999001030
Customer code hoặc Password không chính xác.
145005004
Địa chỉ giao hàng này tạm thời bị tạm ngưng do các nguyên nhân khách quan.
999009010
Không tìm thấy thông tin nguồn gửi tương ứng
999009020
Không tìm thấy thông tin điểm đến tương ứng.
1450033315
Vui lòng điền chính xác Quận/Huyện người gửi/ người nhận
145003204
Đơn hàng bị trùng: Vui lòng cập nhật "txlogisticId" là duy nhất
145005005
Lấy mã vận đơn thất bại
145003100
Mã vận đơn không hợp lệ
145003502
Số lượng mã vận đơn vượt quá 30.
999010010
Trạng thái đơn hàng không thể hủy.
999002000
Không tìm thấy dữ liệu
999001010
Lỗi tham số đầu vào, vui lòng xem trường `msg` để biết chi tiết.
