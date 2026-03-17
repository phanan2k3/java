<%@page import="Dao.DaoSanpham"%>
<%@page import="java.util.List"%>
<%@page import="Entity.Cart"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Dao.DaoCart"%>
<%@page import="Entity.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="zxx">


<meta http-equiv="content-type" content="text/html;charset=UTF-8" />
<!-- /Added by HTTrack -->
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0" />

<title>Giỏ Hàng</title>

<!-- ::::::::::::::Favicon icon::::::::::::::-->
<link rel="shortcut icon" href="assets/images/favicon.ico"
	type="image/png">

<!-- ::::::::::::::All CSS Files here :::::::::::::: -->
<!-- Vendor CSS -->
<!-- <link rel="stylesheet" href="assets/css/vendor/font-awesome.min.css">
    <link rel="stylesheet" href="assets/css/vendor/ionicons.css">
    <link rel="stylesheet" href="assets/css/vendor/simple-line-icons.css">
    <link rel="stylesheet" href="assets/css/vendor/jquery-ui.min.css"> -->

<!-- Plugin CSS -->
<!-- <link rel="stylesheet" href="assets/css/plugins/swiper-bundle.min.css">
    <link rel="stylesheet" href="assets/css/plugins/animate.min.css">
    <link rel="stylesheet" href="assets/css/plugins/nice-select.css">
    <link rel="stylesheet" href="assets/css/plugins/venobox.min.css">
    <link rel="stylesheet" href="assets/css/plugins/jquery.lineProgressbar.css">
    <link rel="stylesheet" href="assets/css/plugins/aos.min.css"> -->

<!-- Main CSS -->
<!-- <link rel="stylesheet" href="assets/sass/style.css"> -->

<!-- Use the minified version files listed below for better performance and remove the files listed above -->
<link rel="stylesheet" href="assets/css/vendor/vendor.min.css">
<link rel="stylesheet" href="assets/css/plugins/plugins.min.css">
<link rel="stylesheet" href="assets/css/style.min.css">
<link rel="stylesheet" href="./fontawesome/css/all.css">
</head>

<body>
	<!-- Start Header Area -->
	<jsp:include page="./system/header.jsp"></jsp:include>
	<%
	User nguoi = (User) session.getAttribute("khachhang");
	%>
	<%
	ArrayList<Cart> danhsachcartsession = (ArrayList<Cart>) session.getAttribute("danhsachcart_session");
	List<Cart> danhsachsp = null;
	if (danhsachcartsession != null) {
		DaoCart daocart = new DaoCart();
		danhsachsp = daocart.selectsanphambyid(danhsachcartsession);
		int total = daocart.tongtien(danhsachcartsession);
		int totalsp = daocart.tongtiensp(danhsachcartsession);
		request.setAttribute("sum", total);
		request.setAttribute("sumsp", totalsp);
		request.setAttribute("danhsachcart", danhsachcartsession);
	}
	%>

	<!-- ...:::: Start Breadcrumb Section:::... -->
	<div class="breadcrumb-section breadcrumb-bg-color--golden">
		<div class="breadcrumb-wrapper">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<h3 class="breadcrumb-title">Cart</h3>
						<div
							class="breadcrumb-nav breadcrumb-nav-color--black breadcrumb-nav-hover-color--golden">
							<nav aria-label="breadcrumb">
								<ul>
									<li><a href="index.jsp">Home</a></li>
									<li><a href="shop-grid-sidebar-left.jsp">Shop</a></li>
									<li class="active" aria-current="page">Cart</li>
								</ul>
							</nav>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- ...:::: End Breadcrumb Section:::... -->

	<!-- ...:::: Start Cart Section:::... -->
	<%
	if (nguoi == null) {
	%>
	<h3 class="text-center">
		Giỏ Hàng Của Bạn Đang Trống Bạn Hãy <a href="index.jsp"
			class="link-primary">Quay Lại</a> Mua Hàng Nhé
	</h3>
	<%
	}
	%>
	<br>
	<div class="cart-section">
		<!-- Start Cart Table -->
		<div class="cart-table-wrapper" data-aos="fade-up" data-aos-delay="0">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<div class="table_desc">
							<div class="table_page table-responsive">
								<table>
									<!-- Start Cart Table Head -->
									<thead>
										<tr>
											<th class="product_thumb">Ảnh</th>
											<th class="product_name">Tên</th>
											<th class="product-price">Giá</th>
											<th class="product_quantity">Số Lượng</th>
											<th class="product_total">Tổng Tiền</th>
											<th class="product_remove">Xoá</th>

										</tr>
									</thead>
									<!-- End Cart Table Head -->
									<tbody>
										<%
										if (danhsachcartsession != null) {
											for (Cart kq : danhsachsp) {
												int tongtien = kq.getGia() * kq.getSoluong();
										%>
										<!-- Start Cart Single Item-->
										<tr>
											<input type="hidden" name="idsp" value="<%=kq.getId_sanpham()%>">
											<td class="product_thumb"><a
												href="product-details-default.html"><img
													src="/javaweb_shop/imgupload/<%=kq.getImg()%>" alt=""></a></td>
											<td class="product_name"><a
												href="product-details-default.html"><%=kq.getTen()%></a></td>
											<td class="product-price"><%=kq.getGia()%></td>
											<td class="">
												<form action="" method="post">
													<input type="hidden" name="idsp"
														value="<%=kq.getId_sanpham()%>">
													<div style="display: flex; align-items: center;">
														<a
															href="/javaweb_shop/website/soluongcart?action=giam&idsp=<%=kq.getId_sanpham()%>"
															style="margin-left: 50px; margin-right: 10px"> <i
															class="fa-solid fa-minus"></i>
														</a> <input type="text" name="soluong" class="form-control"
															value="<%=kq.getSoluong()%>"
															style="width: 60px; text-align: center;"
															readonly="readonly"> <a
															href="/javaweb_shop/website/soluongcart?action=tang&idsp=<%=kq.getId_sanpham()%>"
															style="margin-left: 10px; margin-right: 10px"> <i
															class="fa-solid fa-plus"></i>
														</a>
													</div>

												</form>

											</td>
											<td class="product_total"><%=tongtien%></td>
											<td class="product_remove"><a
												href="/javaweb_shop/website/xoacart?idsp=<%=kq.getId_sanpham()%>"><i
													class="fa fa-trash-o"></i></a></td>
										</tr>
										<!-- End Cart Single Item-->
										<%
										}
										}
										%>
										<tr>
											<td><h4>Tổng Tiền</h4></td>
											<td></td>
											<td></td>
											<td></td>
											<td>${sum}</td>

										</tr>


									</tbody>
								</table>
							</div>
							<div class="cart_submit">
								<a href="checkout.jsp" class="btn btn-md btn-golden">Thanh
									Toán</a> <a href="/javaweb_shop/website/deleteallcart"
									class="btn btn-md btn-golden">Xoá Tất Cả Giỏ Hàng</a> <a
									href="index.jsp" class="btn btn-md btn-golden">Quay Lại Mua
									Hàng</a>

							</div>
						</div>
					</div>
				</div>
			</div>

		</div>
		<!-- End Cart Table -->

		<!-- Start Coupon Start -->

	</div>
	<div id="alertMessage" style="display: none;">${thongbaocart}</div>
	<script>
		// Lấy nội dung thông báo từ phần tử "alertMessage"
		var message = document.getElementById("alertMessage").textContent;

		// Kiểm tra xem thông báo có giá trị không rỗng
		if (message) {
			alert(message);
		}
	</script>
	<!-- ...:::: End Cart Section:::... -->

	<br>
	<br>
	<jsp:include page="./system/footer.jsp"></jsp:include>
	<!-- End Modal Quickview cart -->

	<!-- ::::::::::::::All JS Files here :::::::::::::: -->
	<!-- Global Vendor, plugins JS -->
	<!-- <script src="assets/js/vendor/modernizr-3.11.2.min.js"></script>
    <script src="assets/js/vendor/jquery-3.5.1.min.js"></script>
    <script src="assets/js/vendor/jquery-migrate-3.3.0.min.js"></script>
    <script src="assets/js/vendor/popper.min.js"></script>
    <script src="assets/js/vendor/bootstrap.min.js"></script>
    <script src="assets/js/vendor/jquery-ui.min.js"></script>  -->

	<!--Plugins JS-->
	<!-- <script src="assets/js/plugins/swiper-bundle.min.js"></script>
    <script src="assets/js/plugins/material-scrolltop.js"></script>
    <script src="assets/js/plugins/jquery.nice-select.min.js"></script>
    <script src="assets/js/plugins/jquery.zoom.min.js"></script>
    <script src="assets/js/plugins/venobox.min.js"></script>
    <script src="assets/js/plugins/jquery.waypoints.js"></script>
    <script src="assets/js/plugins/jquery.lineProgressbar.js"></script>
    <script src="assets/js/plugins/aos.min.js"></script>
    <script src="assets/js/plugins/jquery.instagramFeed.js"></script>
    <script src="assets/js/plugins/ajax-mail.js"></script> -->

	<!-- Use the minified version files listed below for better performance and remove the files listed above -->
	<script src="assets/js/vendor/vendor.min.js"></script>
	<script src="assets/js/plugins/plugins.min.js"></script>

	<!-- Main JS -->
	<script src="assets/js/main.js"></script>
</body>


</html>