<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1.0, user-scalable=0">
<meta name="description" content="POS - Bootstrap Admin Template">
<meta name="keywords"
	content="admin, estimates, bootstrap, business, corporate, creative, invoice, html5, responsive, Projects">
<meta name="author" content="Dreamguys - Bootstrap Admin Template">
<meta name="robots" content="noindex, nofollow">
<title>Cập Nhập Người Sử Dụng</title>

<link rel="shortcut icon" type="image/x-icon"
	href="assets/img/favicon.jpg">

<link rel="stylesheet" href="assets/css/bootstrap.min.css">

<link rel="stylesheet" href="assets/css/animate.css">

<link rel="stylesheet" href="assets/plugins/select2/css/select2.min.css">

<link rel="stylesheet" href="assets/css/dataTables.bootstrap4.min.css">

<link rel="stylesheet"
	href="assets/plugins/fontawesome/css/fontawesome.min.css">
<link rel="stylesheet" href="assets/plugins/fontawesome/css/all.min.css">

<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>


	<div class="main-wrapper">
		<jsp:include page="./system/header.jsp"></jsp:include>
		<div class="page-wrapper">
			<div class="content">
				<div class="page-header">
					<div class="page-title">
						<h4>Cập Nhập Người Sử Dụng</h4>

					</div>
				</div>
				<form action="/javaweb_shop/website/admin/edituser" method="post">
					<div class="card">
						<div class="card-body">
							<div class="row">
							<div class="col-12">
									<div class="form-group">
										<label>ID</label> <input type="text" name="id" value="${list.id_user}">
									</div>

								</div>
								<div class="col-12">
									<div class="form-group">
										<label>Tên</label> <input type="text" name="ten" value="${list.ten}">
									</div>

								</div>
								<div class="col-12">
									<div class="form-group">
										<label>Địa Chỉ</label> <input type="text" name="diachi" value="${list.diachi}">
									</div>

								</div>
								<div class="col-12">
									<div class="form-group">
										<label>Số Điện Thoại</label> <input type="text" name="sdt" value="${list.sdt}">
									</div>

								</div>
								<div class="col-12">
									<div class="form-group">
										<label>Email</label> <input type="text" name="email" value="${list.email}">
									</div>

								</div>
								<div class="col-12">
									<div class="form-group">
										<label>Password</label>
										<div class="pass-group">
											<input type="password" class=" pass-input" name="password" value="${list.password}"> <span
												class="fas toggle-password fa-eye-slash"></span>
										</div>
									</div>
								</div>
								<div class="col-12">
									<div class="form-group">
										<label>Ngày Sinh</label> <input type="date"
											class="form-control" name="ngaysinh" value="${list.ngaysinh}">
									</div>

								</div>
								<div class="col-12">
									<div class="form-group">
										<label>Phân Quyền</label> <select class="select"
											name="phanquyen" value="${list.role}">
											<option value="">ADMIN(1),USER(2) </option>
											<option value="1">1</option>
											<option value="0">0</option>
										</select>
									</div>


								</div>

								<div class="col-lg-12">
									<input type="submit" value="Cập Nhập"
										class="btn btn-submit me-2"> <input type="reset"
										value="Nhập Lại" class="btn btn-cancel">
								</div>
							</div>
						</div>
					</div>
						<div id="alertMessage" style="display: none;">${thongbao}</div>
				</form>
			</div>
		</div>
	</div>

	
	<script>
		// Lấy nội dung thông báo từ phần tử "alertMessage"
		var message = document.getElementById("alertMessage").textContent;

		// Kiểm tra xem thông báo có giá trị không rỗng
		if (message) {
			alert(message);
		}
	</script>


	<script src="assets/js/jquery-3.6.0.min.js"></script>

	<script src="assets/js/feather.min.js"></script>

	<script src="assets/js/jquery.slimscroll.min.js"></script>

	<script src="assets/js/jquery.dataTables.min.js"></script>
	<script src="assets/js/dataTables.bootstrap4.min.js"></script>

	<script src="assets/js/bootstrap.bundle.min.js"></script>

	<script src="assets/plugins/select2/js/select2.min.js"></script>

	<script src="assets/plugins/sweetalert/sweetalert2.all.min.js"></script>
	<script src="assets/plugins/sweetalert/sweetalerts.min.js"></script>

	<script src="assets/js/script.js"></script>
</body>
</html>