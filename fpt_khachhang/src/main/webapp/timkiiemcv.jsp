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
		sv = daosv.seachcongvingbycmnd(thongtintk);
	} else if ("Ten".equals(loaitk)) {
		sv = daosv.seachcongvingbyname(thongtintk);
	} else if ("matruong".equals(loaitk)) {
		sv = daosv.seachcongviecbymatr(thongtintk);
		
	}else {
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
		</table>
	</div>

	<script src="./bootstrap/js/bootstrap.bundle.min.js"></script>
</body>

</html>