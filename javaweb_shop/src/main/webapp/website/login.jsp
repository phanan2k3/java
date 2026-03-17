<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="zxx">


<meta http-equiv="content-type" content="text/html;charset=UTF-8" />
<!-- /Added by HTTrack -->
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0" />

<title>Đăng Nhập</title>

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
<link rel="stylesheet" href="assets/css/stylenew.css">
<link rel="stylesheet" href="./fontawesome/css/all.css">
</head>

<body>
	<jsp:include page="./system/header.jsp"></jsp:include>

	<!--  Start Offcanvas Mobile Menu Section -->
	<div id="mobile-menu-offcanvas"
		class="offcanvas offcanvas-rightside offcanvas-mobile-menu-section">
		<!-- Start Offcanvas Header -->
		<div class="offcanvas-header text-right">
			<button class="offcanvas-close">
				<i class="ion-android-close"></i>
			</button>
		</div>
		<!-- End Offcanvas Header -->
		<!-- Start Offcanvas Mobile Menu Wrapper -->
		<div class="offcanvas-mobile-menu-wrapper">
			<!-- Start Mobile Menu  -->
			<div class="mobile-menu-bottom">
				<!-- Start Mobile Menu Nav -->
				<div class="offcanvas-menu">
					<ul>
						<li><a href="#"><span>Home</span></a>
							<ul class="mobile-sub-menu">
								<li><a href="index.html">Home 1</a></li>
								<li><a href="index-2.html">Home 2</a></li>
								<li><a href="index-3.html">Home 3</a></li>
								<li><a href="index-4.html">Home 4</a></li>
							</ul></li>
						<li><a href="#"><span>Shop</span></a>
							<ul class="mobile-sub-menu">
								<li><a href="#">Shop Layout</a>
									<ul class="mobile-sub-menu">
										<li><a href="shop-grid-sidebar-left.html">Grid Left
												Sidebar</a></li>
										<li><a href="shop-grid-sidebar-right.html">Grid Right
												Sidebar</a></li>
										<li><a href="shop-full-width.html">Full Width</a></li>
										<li><a href="shop-list-sidebar-left.html">List Left
												Sidebar</a></li>
										<li><a href="shop-list-sidebar-right.html">List Right
												Sidebar</a></li>
									</ul></li>
							</ul>
							<ul class="mobile-sub-menu">
								<li><a href="#">Shop Pages</a>
									<ul class="mobile-sub-menu">
										<li><a href="cart.html">Cart</a></li>
										<li><a href="empty-cart.html">Empty Cart</a></li>
										<li><a href="wishlist.html">Wishlist</a></li>
										<li><a href="compare.html">Compare</a></li>
										<li><a href="checkout.html">Checkout</a></li>
										<li><a href="login.html">Login</a></li>
										<li><a href="my-account.html">My Account</a></li>
									</ul></li>
							</ul>
							<ul class="mobile-sub-menu">
								<li><a href="#">Product Single</a>
									<ul class="mobile-sub-menu">
										<li><a href="product-details-default.html">Product
												Default</a></li>
										<li><a href="product-details-variable.html">Product
												Variable</a></li>
										<li><a href="product-details-affiliate.html">Product
												Referral</a></li>
										<li><a href="product-details-group.html">Product
												Group</a></li>
										<li><a href="product-details-single-slide.html">Product
												Slider</a></li>
										<li><a href="product-details-tab-left.html">Product
												Tab Left</a></li>
										<li><a href="product-details-tab-right.html">Product
												Tab Right</a></li>
										<li><a href="product-details-gallery-left.html">Product
												Gallery Left</a></li>
										<li><a href="product-details-gallery-right.html">Product
												Gallery Right</a></li>
										<li><a href="product-details-sticky-left.html">Product
												Sticky Left</a></li>
										<li><a href="product-details-sticky-right.html">Product
												Sticky right</a></li>
									</ul></li>
							</ul></li>
						<li><a href="#"><span>Blogs</span></a>
							<ul class="mobile-sub-menu">
								<li><a href="#">Blog Grid</a>
									<ul class="mobile-sub-menu">
										<li><a href="blog-grid-sidebar-left.html">Blog Grid
												Sidebar left</a></li>
										<li><a href="blog-grid-sidebar-right.html">Blog Grid
												Sidebar Right</a></li>
									</ul></li>
								<li><a href="blog-full-width.html">Blog Full Width</a></li>
								<li><a href="#">Blog List</a>
									<ul class="mobile-sub-menu">
										<li><a href="blog-list-sidebar-left.html">Blog List
												Sidebar left</a></li>
										<li><a href="blog-list-sidebar-right.html">Blog List
												Sidebar Right</a></li>
									</ul></li>
								<li><a href="#">Blog Single</a>
									<ul class="mobile-sub-menu">
										<li><a href="blog-single-sidebar-left.html">Blog
												Single Sidebar left</a></li>
										<li><a href="blog-single-sidebar-right.html">Blog
												Single Sidebar Right</a></li>
									</ul></li>
							</ul></li>
						<li><a href="#"><span>Pages</span></a>
							<ul class="mobile-sub-menu">
								<li><a href="faq.html">Frequently Questions</a></li>
								<li><a href="privacy-policy.html">Privacy Policy</a></li>
								<li><a href="404.html">404 Page</a></li>
							</ul></li>
						<li><a href="about-us.html">About Us</a></li>
						<li><a href="contact-us.html">Contact Us</a></li>
					</ul>
				</div>
				<!-- End Mobile Menu Nav -->
			</div>
			<!-- End Mobile Menu -->

			<!-- Start Mobile contact Info -->
			<div class="mobile-contact-info">
				<div class="logo">
					<a href="index.html"><img
						src="assets/images/logo/logo_white.png" alt=""></a>
				</div>

				<address class="address">
					<span>Address: Your address goes here.</span> <span>Call Us:
						0123456789, 0123456789</span> <span>Email: demo@example.com</span>
				</address>

				<ul class="social-link">
					<li><a href="#"><i class="fa fa-facebook"></i></a></li>
					<li><a href="#"><i class="fa fa-twitter"></i></a></li>
					<li><a href="#"><i class="fa fa-instagram"></i></a></li>
					<li><a href="#"><i class="fa fa-linkedin"></i></a></li>
				</ul>

				<ul class="user-link">
					<li><a href="wishlist.html">Wishlist</a></li>
					<li><a href="cart.html">Cart</a></li>
					<li><a href="checkout.html">Checkout</a></li>
				</ul>
			</div>
			<!-- End Mobile contact Info -->

		</div>
		<!-- End Offcanvas Mobile Menu Wrapper -->
	</div>
	<!-- ...:::: End Offcanvas Mobile Menu Section:::... -->

	<!-- Start Offcanvas Mobile Menu Section -->
	<div id="offcanvas-about"
		class="offcanvas offcanvas-rightside offcanvas-mobile-about-section">
		<!-- Start Offcanvas Header -->
		<div class="offcanvas-header text-right">
			<button class="offcanvas-close">
				<i class="ion-android-close"></i>
			</button>
		</div>
		<!-- End Offcanvas Header -->
		<!-- Start Offcanvas Mobile Menu Wrapper -->
		<!-- Start Mobile contact Info -->
		<div class="mobile-contact-info">
			<div class="logo">
				<a href="index.html"><img
					src="assets/images/logo/logo_white.png" alt=""></a>
			</div>

			<address class="address">
				<span>Address: Your address goes here.</span> <span>Call Us:
					0123456789, 0123456789</span> <span>Email: demo@example.com</span>
			</address>

			<ul class="social-link">
				<li><a href="#"><i class="fa fa-facebook"></i></a></li>
				<li><a href="#"><i class="fa fa-twitter"></i></a></li>
				<li><a href="#"><i class="fa fa-instagram"></i></a></li>
				<li><a href="#"><i class="fa fa-linkedin"></i></a></li>
			</ul>

			<ul class="user-link">
				<li><a href="wishlist.html">Wishlist</a></li>
				<li><a href="cart.html">Cart</a></li>
				<li><a href="checkout.html">Checkout</a></li>
			</ul>
		</div>
		<!-- End Mobile contact Info -->
	</div>
	<!-- ...:::: End Offcanvas Mobile Menu Section:::... -->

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
				<li><a href="cart.html" class="btn btn-block btn-golden">View
						Cart</a></li>
				<li><a href="compare.html"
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
						<h3 class="breadcrumb-title">Login</h3>
						<div
							class="breadcrumb-nav breadcrumb-nav-color--black breadcrumb-nav-hover-color--golden">
							<nav aria-label="breadcrumb">
								<ul>
									<li><a href="index.html">Home</a></li>
									<li><a href="shop-grid-sidebar-left.html">Shop</a></li>
									<li class="active" aria-current="page">Login</li>
								</ul>
							</nav>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- ...:::: End Breadcrumb Section:::... -->

	<!-- ...:::: Start Customer Login Section :::... -->
	<script>
		<c:if test="${not empty thongbaothanhcong}">
		var successMessage = "${thongbaothanhcong}";
		alert(successMessage);
		</c:if>
	</script>

	<div class="customer-login">
		<div class="container">
			<div class="row">
				<!--login area start-->
				<div class="col-lg-12 col-md-12 mb-5">
					<div class="account_form" data-aos="fade-up" data-aos-delay="0">
						<h3 class="text-center">Đăng Nhập</h3>
						<form action="/javaweb_shop/website/dangnhap" method="post">
							<div class="default-form-box">
								<label>Email <span>*</span></label> <input type="email" name="email" value="${email}">
							</div>
							<div class="default-form-box">
								<label>Passwords <span>*</span></label> <input type="password" name="mk" value="${mk}">
							</div>
							<div class="login_submit">
								<button class="btn btn-md btn-black-default-hover mb-4"
									type="submit">Đăng Nhập</button>
								<label class="checkbox-default mb-4" for="offer"> <input
									type="checkbox" id="offer"> <span>Remember me</span>
								</label> 
								<p><span> Bạn Chưa Có Tài Khoản Hãy  <a href="register.jsp" class="red">Đăng Ký</a></span></p>
								<label for=""> <a href="#">Lost your
										password?</a></label>
                              <p class="red"> <c:out value="${loidangnhap}"></c:out> </p>
							</div>
						</form>
					</div>
				</div>
				<!--login area start-->


			</div>
		</div>
	</div>

	<jsp:include page="./system/footer.jsp"></jsp:include>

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