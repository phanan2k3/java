
<%@page import="Entity.User"%>
<%@page import="Entity.Bill"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Dao.DaoBill"%>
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

<title>Tài Khoản</title>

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
	<%
	User nguoi = (User) session.getAttribute("khachhang");
	%>

	<jsp:include page="./system/header.jsp"></jsp:include>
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
						<h3 class="breadcrumb-title">My Account</h3>
						<div
							class="breadcrumb-nav breadcrumb-nav-color--black breadcrumb-nav-hover-color--golden">
							<nav aria-label="breadcrumb">
								<ul>
									<li><a href="index.jsp">Home</a></li>
									<li><a href="shop-grid-sidebar-left.jsp">Shop</a></li>
									<li class="active" aria-current="page">My Account</li>
								</ul>
							</nav>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- ...:::: End Breadcrumb Section:::... -->

	<!-- ...:::: Start Account Dashboard Section:::... -->
	<div class="account-dashboard">
		<div class="container">
			<div class="row">
				<div class="col-sm-12 col-md-3 col-lg-3">
					<!-- Nav tabs -->
					<div class="dashboard_tab_button" data-aos="fade-up"
						data-aos-delay="0">
						<ul role="tablist" class="nav flex-column dashboard-list">

							<li><a href="#orders" data-bs-toggle="tab"
								class="nav-link btn btn-block btn-md btn-black-default-hover">Đơn
									Đặt Hàng</a></li>

							<li><a href="#account-details" data-bs-toggle="tab"
								class="nav-link btn btn-block btn-md btn-black-default-hover">Chi
									Tiết Tài Khoản</a></li>

						</ul>
					</div>
				</div>
				<div class="col-sm-12 col-md-9 col-lg-9">
					<!-- Tab panes -->
					<div class="tab-content dashboard_content" data-aos="fade-up"
						data-aos-delay="200">



						<div class="tab-pane fade" id="orders">
							<h4>Đơn Đặt Hàng</h4>
							<div class="table_page table-responsive">
								<table>
									<thead>
										<tr>
											<th>STT</th>
											<th>Ngày Đặt</th>
											<th>Số Lượng</th>
											<th>Tổng Tiền</th>
											<th>Tình Trạng Đơn Hàng</th>
										</tr>
									</thead>
									<tbody>
										<%
										if (nguoi != null) {
											DaoBill daobill = new DaoBill();
											ArrayList<Bill> bill = daobill.selectByid_order(nguoi.getId_user());
											int i = 1;
											for (Bill kq : bill) {
										%>
										<tr>
											<td><%=i%></td>
											<td><%=kq.getNagydathang()%></td>
											<td><%=kq.getSoluong()%></span></td>
											<td><%=kq.getTongbill()%></td>


											<td>
												<%
												String trangThai = kq.getTrangthai();
												if (trangThai.equals("0")) {
												%>Đơn Hàng Mới <%
												} if (trangThai.equals("1")) {
												%> Đã Duyệt Đơn <%
												}
												%>
											</td>
										</tr>
										<%
										i++;
										}
										} else {
										// Hiển thị một dòng trắng nếu nguoi là null
										%>
										<tr>
											<td></td>
											<td></td>
											<td></td>
											<td></td>
											<td></td>
										</tr>
										<%
										}
										%>
									</tbody>

								</table>
							</div>
						</div>


						<div class="tab-pane fade" id="account-details">
							<h3>Tài Khoản</h3>
							<div class="login">
								<div class="login_form_container">
									<div class="account_login_form">
										<form action="/javaweb_shop/website/chitiettaikhoanuser"
											method="post">
											<c:choose>
												<c:when test="${not empty sessionScope.khachhang}">
													<!-- Phiên "khachhang" tồn tại -->
													<div class="default-form-box mb-20">
														<input readonly="readonly" type="hidden" name="id"
															value="${sessionScope.khachhang.id_user}">
													</div>
													<div class="default-form-box mb-20">
														<label>Tên </label> <input type="text" name="ten"
															value="${sessionScope.khachhang.ten}">
													</div>
													<div class="default-form-box mb-20">
														<label>Địa Chỉ</label> <input type="text" name="diachi"
															value="${sessionScope.khachhang.diachi}">
													</div>
													<div class="default-form-box mb-20">
														<label>Số Điện Thoại</label> <input type="text" name="sdt"
															value="${sessionScope.khachhang.sdt}">
													</div>
													<div class="default-form-box mb-20">
														<label>Email</label> <input type="text" name="email"
															value="${sessionScope.khachhang.email}">
													</div>
													<div class="default-form-box mb-20">
														<label>Password</label> <input type="password"
															name="password"
															value="${sessionScope.khachhang.password}">
													</div>
													<div class="default-form-box mb-20">
														<label>Ngày Sinh</label> <input type="date"
															name="ngaysinh"
															value="${sessionScope.khachhang.ngaysinh}">
													</div>

													<div class="save_button mt-3">
														<button class="btn btn-md btn-black-default-hover"
															type="submit">Cập Nhập Tài Khoản</button>
													</div>
												</c:when>

												<c:otherwise>
													<!-- Phiên "khachhang" không tồn tại -->
													<div class="default-form-box mb-20">
														<label>Tên </label> <input type="text" name="first-name">
													</div>
													<div class="default-form-box mb-20">
														<label>Địa Chỉ</label> <input type="text" name="last-name">
													</div>
													<div class="default-form-box mb-20">
														<label>Số Điện Thoại</label> <input type="text" name="sdt">
													</div>
													<div class="default-form-box mb-20">
														<label>Email</label> <input type="text" name="email-name">
													</div>
													<div class="default-form-box mb-20">
														<label>Password</label> <input type="password"
															name="user-password">
													</div>
													<div class="default-form-box mb-20">
														<label>Ngày Sinh</label> <input type="date"
															name="birthday">
													</div>

													<div class="save_button mt-3">
														<button class="btn btn-md btn-black-default-hover"
															type="submit">Cập Nhập Tài Khoản</button>
													</div>
												</c:otherwise>
											</c:choose>
											<div id="alertMessage" style="display: none;">${thongbao}</div>
										</form>
									</div>
								</div>
							</div>
						</div>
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
	<!-- ...:::: End Account Dashboard Section:::... -->
	<br>
	<br>
	<jsp:include page="./system/footer.jsp"></jsp:include>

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