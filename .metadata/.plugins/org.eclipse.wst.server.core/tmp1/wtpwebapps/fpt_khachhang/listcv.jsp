<%@page import="Model.SinhVien"%>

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
				<form class="d-flex" action="timkiemsinhvienvl" method="post">

					<select class="form-select" aria-label="Default select example"
						name="loaitimkiem" style="margin-right: 15px">
						<option selected>Chọn Cột Muốn Tìm Kiếm</option>

						<option value="SoCMND">Số CMND</option>
						<option value="Ten">Tên</option>
						<option value="matruong">Mã Trường(Tốt Nghiệp)</option>


					</select> <input class="form-control me-2" type="text" name="thongtin"
						placeholder="Tìm Kiếm Sinh Viên">
					<button class="btn btn-primary" type="submit">
						<i class="fa-solid fa-magnifying-glass"></i>
					</button>
				</form>
			</div>
		</div>
		<h3 class="text-center">Thông Tin Sinh Viên Việc Làm</h3>
	
			<table class="table table-striped table-bordered table-hover">
				<thead>
					<tr>
						<th>Số CMND</th>
						<th>Tên</th>
						<th>Mã Ngành(Tốt Nghiệp)</th>
						<th>Mã Trường(Tốt Nghiệp)</th>
						<th>Mã Ngành(Công Ty)</th>
						<th>Tên (Công Ty)</th>
						<th>Thời Gian Làm Việc</th>
						<th>Action</th>

					</tr>
				</thead>
				<tbody>
					<%
					DaoSinhVien daosv = new DaoSinhVien();
					ArrayList<SinhVien> sv = daosv.selectcongviec();
					for (SinhVien kq : sv) {
					%>
					<tr>
						<td><%=kq.getSoCMND()%></td>
						<td><%=kq.getHoTen()%></td>
						<td><%=kq.getMaNganhTN()%></td>
						<td><%=kq.getMaTruongTN()%></td>
						<td><%=kq.getManganhCT()%></td>
						<td><%=kq.getTenCT()%></td>
						<td><%=kq.getTGLV()%></td>
						<td><a href="">Xoá</a> | <a href="">Cập Nhập</a></td>
					</tr>
					<%
					}
					%>

				</tbody>
			</table>
		<div class="">
			<a href="index.jsp" class="btn btn-primary">Thêm Sinh Viên</a>
			<a href="listcv.jsp" class="btn btn-danger">Quay Lại</a>
		</div>
	</div>

	<script src="./bootstrap/js/bootstrap.bundle.min.js"></script>
</body>

</html>