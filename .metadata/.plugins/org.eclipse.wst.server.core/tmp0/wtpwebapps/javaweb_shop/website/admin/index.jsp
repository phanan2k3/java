<%@page import="Dao.DaoSanpham"%>
<%@page import="Dao.DaoDanhmuc"%>
<%@page import="Dao.DAOUser"%>
<%@page import="Dao.DaoCart"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Entity.Bill"%>
<%@page import="Dao.DaoBill"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1.0, user-scalable=0">
<meta name="description" content="POS - Bootstrap Admin Template">
<meta name="keywords"
	content="admin, estimates, bootstrap, business, corporate, creative, management, minimal, modern,  html5, responsive">
<meta name="author" content="Dreamguys - Bootstrap Admin Template">
<meta name="robots" content="noindex, nofollow">
<title>Trang Chủ</title>

<link rel="shortcut icon" type="image/x-icon"
	href="assets/img/favicon.jpg">

<link rel="stylesheet" href="assets/css/bootstrap.min.css">

<link rel="stylesheet" href="assets/css/animate.css">

<link rel="stylesheet" href="assets/css/dataTables.bootstrap4.min.css">

<link rel="stylesheet"
	href="assets/plugins/fontawesome/css/fontawesome.min.css">
<link rel="stylesheet" href="assets/plugins/fontawesome/css/all.min.css">

<link rel="stylesheet" href="assets/css/style.css">
<link rel="stylesheet" href="../fontawesome/css/all.css">
</head>
<body>

	<div class="main-wrapper">

		<jsp:include page="./system/header.jsp"></jsp:include>



		<div class="page-wrapper">
			<div class="content">
				<div class="row">

					<div class="col-lg-3 col-sm-6 col-12 d-flex">

						<div class="dash-count">
							<div class="dash-counts">
								<%
								DAOUser nguoi = new DAOUser();
								int kq = nguoi.demsoluong();
								%>
								<h4><%=kq%></h4>
								<h5>Tài Khoản</h5>
							</div>
							<div class="dash-imgs">
								<a href="/javaweb_shop/website/admin/listuser"> <i
									class="fa-regular fa-user"></i>
								</a>

							</div>

						</div>

					</div>

					<div class="col-lg-3 col-sm-6 col-12 d-flex">
						<div class="dash-count das1">
							<div class="dash-counts">
									<%
								DaoBill dm12 = new DaoBill();
								int kq2 = dm12.demsoluong();
								%>
								<h4><%=kq2%></h4>
								<h5>Đơn Hàng</h5>
							</div>
							<div class="dash-imgs">
								<a href="/javaweb_shop/website/admin/dansachbill"> <i
									class="fa-solid fa-cart-shopping"></i>
								</a>

							</div>
						</div>
					</div>

					<div class="col-lg-3 col-sm-6 col-12 d-flex">
						<div class="dash-count das2">
							<div class="dash-counts">
									<%
								DaoSanpham dm122 = new DaoSanpham();
								int kq21 = dm122.demsoluong();
								%>
								<h4><%=kq21%></h4>
								<h5>Sản Phẩm</h5>
							</div>
							<div class="dash-imgs">
								<a href="/javaweb_shop/website/admin/listsp"> <i
									class="fa-solid fa-heart"></i>
								</a>

							</div>
						</div>
					</div>

					<div class="col-lg-3 col-sm-6 col-12 d-flex">
						<div class="dash-count das3">
							<div class="dash-counts">
								<%
								DaoDanhmuc dm = new DaoDanhmuc();
								int kq1 = dm.demsoluong();
								%>
								<h4><%=kq1%></h4>
								
								<h5>Danh Mục</h5>
							</div>
							<div class="dash-imgs">
								<a href="/javaweb_shop/website/admin/danhsachdanhmuc"> <i
									class="fa-solid fa-file"></i>
								</a>

							</div>
						</div>
					</div>

				</div>
				<div class="row">
					<div class="col-lg-6 col-sm-12 col-12 d-flex"></div>
					<div class="col-lg-6 col-sm-12 col-12 d-flex">
						<div class="card flex-fill"></div>
					</div>
				</div>
				<div class="card mb-0">
					<div class="card-body"></div>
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

	<script src="assets/plugins/apexchart/apexcharts.min.js"></script>
	<script src="assets/plugins/apexchart/chart-data.js"></script>

	<script src="assets/js/script.js"></script>
</body>
</html>