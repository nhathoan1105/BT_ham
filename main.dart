import 'dart:io';

// Danh sách giỏ hàng
List<Map<String, dynamic>> gioHang = [];

// ================== THÊM SẢN PHẨM ==================
void themSanPham() {
  stdout.write("Nhập tên sản phẩm: ");
  String ten = stdin.readLineSync()!;

  stdout.write("Nhập số lượng: ");
  int soLuong = int.parse(stdin.readLineSync()!);

  stdout.write("Nhập giá tiền: ");
  double gia = double.parse(stdin.readLineSync()!);

  gioHang.add({
    "ten": ten,
    "soLuong": soLuong,
    "gia": gia,
  });

  print(">> Thêm sản phẩm thành công!");
}

// ================== SỬA SẢN PHẨM ==================
void suaSanPham() {
  if (gioHang.isEmpty) {
    print("Giỏ hàng đang trống!");
    return;
  }

  stdout.write("Nhập tên sản phẩm cần sửa: ");
  String ten = stdin.readLineSync()!;

  bool timThay = false;

  for (int i = 0; i < gioHang.length; i++) {
    if (gioHang[i]["ten"] == ten) {
      stdout.write("Tên mới: ");
      gioHang[i]["ten"] = stdin.readLineSync()!;

      stdout.write("Số lượng mới: ");
      gioHang[i]["soLuong"] = int.parse(stdin.readLineSync()!);

      stdout.write("Giá mới: ");
      gioHang[i]["gia"] = double.parse(stdin.readLineSync()!);

      print(">> Cập nhật thành công!");
      timThay = true;
      break;
    }
  }

  if (!timThay) {
    print("Không tìm thấy sản phẩm.");
  }
}

// ================== XÓA SẢN PHẨM ==================
void xoaSanPham() {
  if (gioHang.isEmpty) {
    print("Giỏ hàng đang trống!");
    return;
  }

  stdout.write("Nhập tên sản phẩm cần xóa: ");
  String ten = stdin.readLineSync()!;

  bool timThay = false;

  for (int i = 0; i < gioHang.length; i++) {
    if (gioHang[i]["ten"] == ten) {
      gioHang.removeAt(i);
      print(">> Xóa thành công!");
      timThay = true;
      break;
    }
  }

  if (!timThay) {
    print("Không tìm thấy sản phẩm.");
  }
}

// ================== HIỂN THỊ ==================
void hienThiGioHang() {
  if (gioHang.isEmpty) {
    print("Giỏ hàng trống!");
    return;
  }

  print("\n========== GIỎ HÀNG ==========");

  for (int i = 0; i < gioHang.length; i++) {
    print("Sản phẩm ${i + 1}");
    print("Tên: ${gioHang[i]["ten"]}");
    print("Số lượng: ${gioHang[i]["soLuong"]}");
    print("Giá: ${gioHang[i]["gia"]}");
    print(
        "Thành tiền: ${gioHang[i]["soLuong"] * gioHang[i]["gia"]}");
    print("-----------------------------");
  }
}

// ================== TỔNG TIỀN ==================
void tinhTongTien() {
  double tongTien = 0;

  for (int i = 0; i < gioHang.length; i++) {
    tongTien +=
        gioHang[i]["soLuong"] * gioHang[i]["gia"];
  }

  print("Tổng tiền hóa đơn: $tongTien VNĐ");
}

// ================== MAIN ==================
void main() {
  int chon = 0;

  while (chon != 6) {
    print("\n========== QUẢN LÝ HÓA ĐƠN ==========");
    print("1. Thêm sản phẩm");
    print("2. Sửa sản phẩm");
    print("3. Xóa sản phẩm");
    print("4. Hiển thị giỏ hàng");
    print("5. Tính tổng tiền");
    print("6. Thoát");

    stdout.write("Nhập lựa chọn: ");
    chon = int.parse(stdin.readLineSync()!);

    switch (chon) {
      case 1:
        themSanPham();
        break;

      case 2:
        suaSanPham();
        break;

      case 3:
        xoaSanPham();
        break;

      case 4:
        hienThiGioHang();
        break;

      case 5:
        tinhTongTien();
        break;

      case 6:
        print("Thoát chương trình.");
        break;

      default:
        print("Lựa chọn không hợp lệ!");
    }
  }
}