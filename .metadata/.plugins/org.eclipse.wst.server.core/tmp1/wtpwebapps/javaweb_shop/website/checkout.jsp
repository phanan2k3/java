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

<title>Thanh Toán</title>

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
		request.setAttribute("danhsachcart", danhsachcartsession);
	}
	%>



	<!-- Start Offcanvas Addcart Section -->
	<div id="offcanvas-add-cart"
		class="offcanvas offcanvas-rightside offcanvas-add-cart-section">
		<!-- Start Offcanvas Header -->
		<div class="offcanvas-header text-right">
			<button class="offcanvas-close">
				<i class="ion-android-close"></i>
			</button>
		</div>
		<!-- End Offcanvas Header -->

		<!-- Start  Offcanvas Addcart Wrapper -->
		<div class="offcanvas-add-cart-wrapper">
			<h4 class="offcanvas-title">Shopping Cart</h4>
			<ul class="offcanvas-cart">
				<li class="offcanvas-cart-item-single">
					<div class="offcanvas-cart-item-block">
						<a href="#" class="offcanvas-cart-item-image-link"> <img
							src="assets/images/product/default/home-1/default-1.jpg" alt=""
							class="offcanvas-cart-image">
						</a>
						<div class="offcanvas-cart-item-content">
							<a href="#" class="offcanvas-cart-item-link">Car Wheel</a>
							<div class="offcanvas-cart-item-details">
								<span class="offcanvas-cart-item-details-quantity">1 x </span> <span
									class="offcanvas-cart-item-details-price">$49.00</span>
							</div>
						</div>
					</div>
					<div class="offcanvas-cart-item-delete text-right">
						<a href="#" class="offcanvas-cart-item-delete"><i
							class="fa fa-trash-o"></i></a>
					</div>
				</li>
				<li class="offcanvas-cart-item-single">
					<div class="offcanvas-cart-item-block">
						<a href="#" class="offcanvas-cart-item-image-link"> <img
							src="assets/images/product/default/home-2/default-1.jpg" alt=""
							class="offcanvas-cart-image">
						</a>
						<div class="offcanvas-cart-item-content">
							<a href="#" class="offcanvas-cart-item-link">Car Vails</a>
							<div class="offcanvas-cart-item-details">
								<span class="offcanvas-cart-item-details-quantity">3 x </span> <span
									class="offcanvas-cart-item-details-price">$500.00</span>
							</div>
						</div>
					</div>
					<div class="offcanvas-cart-item-delete text-right">
						<a href="#" class="offcanvas-cart-item-delete"><i
							class="fa fa-trash-o"></i></a>
					</div>
				</li>
				<li class="offcanvas-cart-item-single">
					<div class="offcanvas-cart-item-block">
						<a href="#" class="offcanvas-cart-item-image-link"> <img
							src="assets/images/product/default/home-3/default-1.jpg" alt=""
							class="offcanvas-cart-image">
						</a>
						<div class="offcanvas-cart-item-content">
							<a href="#" class="offcanvas-cart-item-link">Shock Absorber</a>
							<div class="offcanvas-cart-item-details">
								<span class="offcanvas-cart-item-details-quantity">1 x </span> <span
									class="offcanvas-cart-item-details-price">$350.00</span>
							</div>
						</div>
					</div>
					<div class="offcanvas-cart-item-delete text-right">
						<a href="#" class="offcanvas-cart-item-delete"><i
							class="fa fa-trash-o"></i></a>
					</div>
				</li>
			</ul>
			<div class="offcanvas-cart-total-price">
				<span class="offcanvas-cart-total-price-text">Subtotal:</span> <span
					class="offcanvas-cart-total-price-value">$170.00</span>
			</div>
			<ul class="offcanvas-cart-action-button">
				<li><a href="cart.jsp" class="btn btn-block btn-golden">View
						Cart</a></li>
				<li><a href="compare.jsp"
					class=" btn btn-block btn-golden mt-5">Checkout</a></li>
			</ul>
		</div>
		<!-- End  Offcanvas Addcart Wrapper -->

	</div>
	<!-- End  Offcanvas Addcart Section -->

	<!-- Start Offcanvas Mobile Menu Section -->
	<div id="offcanvas-wishlish"
		class="offcanvas offcanvas-rightside offcanvas-add-cart-section">
		<!-- Start Offcanvas Header -->
		<div class="offcanvas-header text-right">
			<button class="offcanvas-close">
				<i class="ion-android-close"></i>
			</button>
		</div>
		<!-- ENd Offcanvas Header -->

		<!-- Start Offcanvas Mobile Menu Wrapper -->
		<div class="offcanvas-wishlist-wrapper">
			<h4 class="offcanvas-title">Wishlist</h4>
			<ul class="offcanvas-wishlist">
				<li class="offcanvas-wishlist-item-single">
					<div class="offcanvas-wishlist-item-block">
						<a href="#" class="offcanvas-wishlist-item-image-link"> <img
							src="assets/images/product/default/home-1/default-1.jpg" alt=""
							class="offcanvas-wishlist-image">
						</a>
						<div class="offcanvas-wishlist-item-content">
							<a href="#" class="offcanvas-wishlist-item-link">Car Wheel</a>
							<div class="offcanvas-wishlist-item-details">
								<span class="offcanvas-wishlist-item-details-quantity">1
									x </span> <span class="offcanvas-wishlist-item-details-price">$49.00</span>
							</div>
						</div>
					</div>
					<div class="offcanvas-wishlist-item-delete text-right">
						<a href="#" class="offcanvas-wishlist-item-delete"><i
							class="fa fa-trash-o"></i></a>
					</div>
				</li>
				<li class="offcanvas-wishlist-item-single">
					<div class="offcanvas-wishlist-item-block">
						<a href="#" class="offcanvas-wishlist-item-image-link"> <img
							src="assets/images/product/default/home-2/default-1.jpg" alt=""
							class="offcanvas-wishlist-image">
						</a>
						<div class="offcanvas-wishlist-item-content">
							<a href="#" class="offcanvas-wishlist-item-link">Car Vails</a>
							<div class="offcanvas-wishlist-item-details">
								<span class="offcanvas-wishlist-item-details-quantity">3
									x </span> <span class="offcanvas-wishlist-item-details-price">$500.00</span>
							</div>
						</div>
					</div>
					<div class="offcanvas-wishlist-item-delete text-right">
						<a href="#" class="offcanvas-wishlist-item-delete"><i
							class="fa fa-trash-o"></i></a>
					</div>
				</li>
				<li class="offcanvas-wishlist-item-single">
					<div class="offcanvas-wishlist-item-block">
						<a href="#" class="offcanvas-wishlist-item-image-link"> <img
							src="assets/images/product/default/home-3/default-1.jpg" alt=""
							class="offcanvas-wishlist-image">
						</a>
						<div class="offcanvas-wishlist-item-content">
							<a href="#" class="offcanvas-wishlist-item-link">Shock
								Absorber</a>
							<div class="offcanvas-wishlist-item-details">
								<span class="offcanvas-wishlist-item-details-quantity">1
									x </span> <span class="offcanvas-wishlist-item-details-price">$350.00</span>
							</div>
						</div>
					</div>
					<div class="offcanvas-wishlist-item-delete text-right">
						<a href="#" class="offcanvas-wishlist-item-delete"><i
							class="fa fa-trash-o"></i></a>
					</div>
				</li>
			</ul>
			<ul class="offcanvas-wishlist-action-button">
				<li><a href="#" class="btn btn-block btn-golden">View
						wishlist</a></li>
			</ul>
		</div>
		<!-- End Offcanvas Mobile Menu Wrapper -->

	</div>
	<!-- End Offcanvas Mobile Menu Section -->

	<!-- Start Offcanvas Search Bar Section -->
	<div id="search" class="search-modal">
		<button type="button" class="close">×</button>
		<form>
			<input type="search" placeholder="type keyword(s) here" />
			<button type="submit" class="btn btn-lg btn-golden">Search</button>
		</form>
	</div>
	<!-- End Offcanvas Search Bar Section -->

	<!-- Offcanvas Overlay -->
	<div class="offcanvas-overlay"></div>

	<!-- ...:::: Start Breadcrumb Section:::... -->
	<div class="breadcrumb-section breadcrumb-bg-color--golden">
		<div class="breadcrumb-wrapper">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<h3 class="breadcrumb-title">Checkout</h3>
						<div
							class="breadcrumb-nav breadcrumb-nav-color--black breadcrumb-nav-hover-color--golden">
							<nav aria-label="breadcrumb">
								<ul>
									<li><a href="index.jsp">Home</a></li>
									<li><a href="shop-grid-sidebar-left.jsp">Shop</a></li>
									<li class="active" aria-current="page">Checkout</li>
								</ul>
							</nav>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- ...:::: End Breadcrumb Section:::... -->

	<!-- ...:::: Start Checkout Section:::... -->
	<div class="checkout-section">
		<div class="container">

			<!-- Start User Details Checkout Form -->
			<div class="checkout_form" data-aos="fade-up" data-aos-delay="400">
				<form action="/javaweb_shop/website/thanhtoan" method="post">
					<div class="row">
						<div class="col-lg-6 col-md-6">

							<h3>Thông Tin Chi Tiết</h3>
							<div class="row">
								<input type="hidden" value="${sessionScope.khachhang.id_user}"
									name="iduser">

								<div class="col-lg-12">

									<div class="default-form-box">
										<label>Tên <span>*</span></label> <input type="text"
											value="${sessionScope.khachhang.ten}" name="ten">
									</div>
								</div>
								<div class="col-lg-6">
									<div class="default-form-box">
										<label>Địa Chỉ<span>*</span></label> <input type="text"
											value="${sessionScope.khachhang.diachi}" name="diachi">
									</div>
								</div>
								<div class="col-12">
									<div class="default-form-box">
										<label>Số Điện Thoại</label> <input type="text"
											value="${sessionScope.khachhang.sdt}" name="sdt">
									</div>
								</div>

								<div class="col-12">
									<div class="default-form-box">
										<label>Email <span>*</span></label> <input
											placeholder="House number and street name" type="email"
											value="${sessionScope.khachhang.email}" name="email">
									</div>
								</div>
								<div class="col-12">
									<div class="default-form-box">
										<label>Ngày Sinh<span>*</span></label> <input type="text"
											value="${sessionScope.khachhang.ngaysinh}" name="ngaysinh">
									</div>
								</div>

							</div>

						</div>
						<div class="col-lg-6 col-md-6">

							<h3>Đơn Hàng Của Bạn</h3>
							<div class="order_table table-responsive">
								<table>
									<thead>
										<tr>
											<th>Ảnh</th>
											<th>Sản Phẩm</th>
											<th>Giá</th>
											<th>Tổng Tiền</th>
										</tr>
									</thead>
									<tbody>

										<%
										int tongldh = 0;
										if (danhsachcartsession != null) {
											for (Cart kq : danhsachsp) {
												int tongtien = kq.getGia() * kq.getSoluong();
												tongldh += kq.getSoluong();
										%>
										<!-- Start Cart Single Item-->
										<tr>
											<input type="hidden" name="idsp"
												value="<%=kq.getId_sanpham()%>">
											<td class="product_thumb"><img
												src="/javaweb_shop/imgupload/<%=kq.getImg()%>" alt=""
												style="width: 100px; height: 100px;"></td>
											<td class="product_name"><%=kq.getTen()%> <strong>
													× <%=kq.getSoluong()%></strong></td>
											<td class="product-price"><%=kq.getGia()%></td>
											<td class="product_total"><%=tongtien%></td>
										</tr>
										<!-- End Cart Single Item-->
										<%
										}
										}
										%>
										<input type="hidden" name="sl" value="<%=tongldh%>">
										<input>
										<tr>
											<td><h4>Tổng Tiền</h4></td>
											<td></td>
											<td></td>

											<td>${sum}</td>

										</tr>


									</tbody>
									<input type="hidden" name="tong" value="${sum}">
									<input>
								</table>
							</div>
							<input type="hidden" name="trangthai" value="0">
							<div class="form-check mb-3">
								<input class="form-check-input" type="radio" name="thanhtoan"
									required="required" id="flexRadioDefault1" value="1"> <label
									class="form-check-label" for="flexRadioDefault1"> Thanh
									Toán Trực Tiếp </label>
							</div>
							<div class="form-check mb-3">
								<input class="form-check-input" type="radio" name="thanhtoan"
									required="required" id="flexRadioDefault2" value="2"> <label
									class="form-check-label" for="flexRadioDefault2">Chuyển
									Khoản</label>
							</div>
							<div class="payment_method">



								<div class="order_button pt-3">

									<input class="btn btn-md btn-black-default-hover" type="submit"
										value="Xác Nhận Thanh Toán ">

								</div>
							</div>

						</div>
					</div>
				</form>
			</div>
			<!-- Start User Details Checkout Form -->
		</div>
	</div>

	<div id="alertMessage" style="display: none;">${thongbaotc}</div>
	<script>
		// Lấy nội dung thông báo từ phần tử "alertMessage"
		var message = document.getElementById("alertMessage").textContent;

		// Kiểm tra xem thông báo có giá trị không rỗng
		if (message) {
			alert(message);
		}
	</script>
	<!-- ...:::: End Checkout Section:::... -->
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