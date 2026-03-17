<%@page import="Model.SinhVien"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Dao.DaoSinhVien"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Danh Sách Tìm Kiếm Sinh Viên</title>

<link rel="stylesheet" href="./bootstrap/css/bootstrap.min.css">
<link rel="stylesheet" href="./fontawesome/css/all.css">

</head>

<body>

	<%
	String thongtintk = (String) request.getAttribute("thongtintk");
	String loaitk = (String) request.getAttribute("loaitk");

	if (thongtintk == null) {
		thongtintk = "";
	}
	if (loaitk == null) {
		loaitk = "";
	}

	DaoSinhVien daosv = new DaoSinhVien();
	ArrayList<SinhVien> sv = new ArrayList<>();

	if ("SoCMND".equals(loaitk)) {
		sv = daosv.searchBySoCMND(thongtintk);
	} else if ("Ten".equals(loaitk)) {
		sv = daosv.searchByTen(thongtintk);
	} else if ("Email".equals(loaitk)) {
		sv = daosv.searchByEmail(thongtintk);
	} else if ("SDT".equals(loaitk)) {
		sv = daosv.searchBySoDT(thongtintk);
	} else if ("Diachi".equals(loaitk)) {
		sv = daosv.searchByDiaChi(thongtintk);
	} else {
		// Xử lý trường hợp khác (nếu cần)
	}
	%>

	<div class="container mt-3">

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
					for (SinhVien kq : sv) {
					%>
					<tr>
						<td><%=kq.getSoCMND()%></td>
						<td><%=kq.getHoTen()%></td>
						<td><%=kq.getEmail()%></td>
						<td><%=kq.getSoDT()%></td>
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
			<a href="list.jsp" class="btn btn-danger">Quay Lại</a>
		</div>
	</div>

	<script src="./bootstrap/js/bootstrap.bundle.min.js"></script>
</body>

</html>