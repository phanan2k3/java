<%@page import="Model.KhachHang"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Dao.DaoKhachHang"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Danh Sách Sinh Viên</title>

<link rel="stylesheet" href="./bootstrap/css/bootstrap.min.css">
<link rel="stylesheet" href="./fontawesome/css/all.css">

</head>

<body>
	<div class="container mt-3">
		<div class="row mb-4">
		
			<div class="col-7">
				<form class="d-flex" action="timkiemsinhvien" method="post">

					<select class="form-select" aria-label="Default select example"
						name="loaitimkiem" style="margin-right: 15px">
						<option selected>Chọn Cột Muốn Tìm Kiếm</option>

						<option value="SoCMND">Số CMND</option>
						<option value="Ten">Tên</option>
						<option value="Email">Email</option>
						<option value="SDT">Số Điện Thoại</option>
						<option value="Diachi">Địa Chỉ</option>
					</select> <input class="form-control me-2" type="text" name="thongtin"
						placeholder="Tìm Kiếm Sinh Viên">
					<button class="btn btn-primary" type="submit">
						<i class="fa-solid fa-magnifying-glass"></i>
					</button>
				</form>
			</div>
		</div>
		<h3 class="text-center">Thông Tin Sinh Viên</h3>
		<table>
			<table class="table table-striped table-bordered table-hover">
				<thead>
					<tr>
						<th>Số CMND</th>
						<th>Tên</th>
						<th>Email</th>
						<th>Số Điện Thoại</th>
						<th>Địa Chỉ</th>
						<th>Action</th>
					</tr>
				</thead>
				<tbody>
					<%
					DaoKhachHang daosv = new DaoKhachHang();
					ArrayList<KhachHang> sv = daosv.selectAll();
					for (KhachHang kq : sv) {
					%>
					<tr>
						<td><%=kq.getCMND()%></td>
						<td><%=kq.getHoTen()%></td>
						<td><%=kq.getEmail()%></td>
						<td><%=kq.getSoDienThoai()%></td>
						<td><%=kq.getDiaChi()%></td>
						<td><a href="">Xoá</a> | <a href="">Cập Nhập</a></td>
					</tr>
					<%
					}
					%>

				</tbody>
			</table>
		</table>
		<div class="">
			<a href="index.jsp" class="btn btn-primary">Thêm Sinh Viên</a>
		</div>
	</div>

	<script src="./bootstrap/js/bootstrap.bundle.min.js"></script>
</body>

</html>