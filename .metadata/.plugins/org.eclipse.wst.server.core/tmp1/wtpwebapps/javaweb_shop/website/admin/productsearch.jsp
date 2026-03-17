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
<title>Danh Sách Tìm Kiếm</title>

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
						<h4>Danh Sách Sản Phẩm</h4>

					</div>
					<div class="page-btn">
						<a href="addproduct.jsp" class="btn btn-added"><img
							src="assets/img/icons/plus.svg" alt="img" class="me-1">Thêm
							Sản Phẩm</a>
					</div>
				</div>

				<div class="card">
					<div class="card-body">
						<div class="table-top">
							<div class="search-set">
								<div class="search-path">
									<a class="btn btn-filter" id="filter_search"> <img
										src="assets/img/icons/filter.svg" alt="img"> <span><img
											src="assets/img/icons/closes.svg" alt="img"></span>
									</a>
								</div>
								<div class="search-input">
									<a class="btn btn-searchset"><img
										src="assets/img/icons/search-white.svg" alt="img"></a>
								</div>
							</div>

						</div>

						<div class="card mb-0" id="filter_inputs">
							<div class="card-body pb-0">
								<form action="/javaweb_shop/website/admin/search" method="post">

									<div class="row">
										<div class="col-lg-6 col-sm-6 col-6">
											<div class="form-group">
												<input type="text" placeholder="Nhập Tên Sản Phẩm"
													name="keyword" value="">
											</div>
										</div>

										<div class="col-lg-6 col-sm-6 col-6">
											<div class="row">
												

												<div class="col-lg-1 col-sm-6 col-12">
													<div class="form-group">
														<button type="submit" class="btn btn-outline-warning">
															<i class="fa fa-search"></i>
														</button>
													</div>
												</div>
											</div>
										</div>
									</div>
								</form>
							</div>
						</div>

						<div class="table-responsive">
							<table class="table  datanew">
								<thead>
									<tr>
										<th><label class="checkboxs"> <input
												type="checkbox" id="select-all"> <span
												class="checkmarks"></span>
										</label></th>
										<th>Sản Phẩm</th>



										<th>Giá</th>
										<th>Mô Tả</th>

										<th>Hành Động</th>
									</tr>
								</thead>

								<tbody>
									<c:forEach items="${list}" var="sp">
										<c:url var="imageURL" value="/uploads/${sp.img}" />

										<tr>
											<td><label class="checkboxs"><input
													type="checkbox"><span class="checkmarks"></span></label></td>


											<td class="productimgname"><a href="javascript:void(0);"
												class="product-img"> <img src='${imageURL}'
													alt="product">
											</a> <a href="">${sp.ten}</a></td>

											<td>${sp.gia}</td>
											<td>${sp.mota}</td>
											<td><a class="me-3" href="editproduct.jsp"> <img
													src="assets/img/icons/edit.svg" alt="img">
											</a> <a class="confirm-text" href="javascript:void(0);"> <img
													src="assets/img/icons/delete.svg" alt="img">
											</a></td>
										</tr>
									</c:forEach>
								</tbody>




							</table>
						</div>
					</div>
				</div>

			</div>
		</div>
	</div>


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