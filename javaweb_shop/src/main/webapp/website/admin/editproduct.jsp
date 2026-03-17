<%@page import="Dao.DaoSanpham"%>
<%@page import="Entity.sanpham"%>
<%@page import="Entity.Danhmuc"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Dao.DaoDanhmuc"%>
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
<title>Cập Nhập Sản Phẩm</title>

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
						<h4>Thêm Sản Phẩm</h4>

					</div>
				</div>

				<div class="card">
					<div class="card-body">
						<div class="row">
							<form action="/javaweb_shop/website/admin/updatesp" method="post"
								enctype="multipart/form-data">
								<div class="col-lg-12 col-sm-12 col-6">
									<%
									String id=request.getParameter("id");
									int id_sp=Integer.parseInt(id);
									DaoDanhmuc daodanhmuc = new DaoDanhmuc();
									sanpham sp = new sanpham();
									ArrayList<Danhmuc> list = daodanhmuc.selectALL();
									%>
									<div class="form-group">
										<label>Thư Mục</label> <select class="select"
											name="tendanhmuc">
											<option>Chọn Thư Mục</option>
											<%
											for (Danhmuc danhMuc : list) {
												if(danhMuc.getId_danhmuc() == id_sp){
											%>
											  
											  	 <option value="<%=danhMuc.getId_danhmuc()%>" selected><%=danhMuc.getTen()%></option>		
											<%
											
											 } else {
												%>
										        <option value="<%=danhMuc.getId_danhmuc()%>"><%=danhMuc.getTen()%></option>
										<%
										    }
										}
										%>
										</select>
									</div>
								

								<div class="col-lg-12">
									<div class="form-group">
										<label>ID</label> <input type="text" name="id"
											readonly="readonly" value="${list.id_sanpham}">
									</div>
								</div>
								<div class="col-lg-12 col-sm-12 col-6">

									<div class="form-group">
										<label>Tên Sản Phẩm</label> <input type="text" name="ten"
											value="${list.ten}">
									</div>
								</div>

								<div class="col-lg-12">
									<div class="form-group">
										<label>Giá</label> <input type="text" name="gia"
											value="${list.gia}">
									</div>
								</div>


								<div class="col-lg-12">
									<div class="form-group">
										<label> Ảnh</label> <input class="form-control" type="file"
											name="anh"> <br> <img
											src="/javaweb_shop/imgupload/${list.img}" alt="Ảnh"
											style="width: 300px; height: 300px" />
									</div>
								</div>
								<div class="col-lg-12">
									<div class="form-group">
										<label>Mô Tả</label>
										<textarea class="form-control" name="mota">${list.mota}</textarea>
									</div>
								</div>


								<div class="col-lg-12">
									<input type="submit" value="Cập Nhập Sản Phẩm"
										class="btn btn-submit me-2"> <input type="reset"
										value="Nhập Lại" class="btn btn-cancel">
								</div>
							</form>

						</div>
						<div id="alertMessage" style="display: none;">${thongbao}</div>
					</div>
				</div>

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