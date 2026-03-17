<%@page import="Entity.Cart"%>
<%@page import="Entity.User"%>
<%@page import="Entity.sanpham"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Dao.DaoSanpham"%>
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

<title>Trang Chủ</title>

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

	<!-- Start Hero Slider Section-->
	<div class="hero-slider-section">
		<!-- Slider main container -->
		<div class="hero-slider-active swiper-container">
			<!-- Additional required wrapper -->
			<div class="swiper-wrapper">
				<!-- Start Hero Single Slider Item -->
				<div class="hero-single-slider-item swiper-slide">
					<!-- Hero Slider Image -->
					<div class="hero-slider-bg">
						<img src="assets/images/hero-slider/home-1/hero-slider-1.jpg"
							alt="">
					</div>
					<!-- Hero Slider Content -->
					<div class="hero-slider-wrapper">
						<div class="container">
							<div class="row">
								<div class="col-auto">
									<div class="hero-slider-content">
										<h4 class="subtitle">New collection</h4>
										<h2 class="title">
											Best Of NeoCon <br> Gold Award
										</h2>
										<a href="product-details-default.jsp"
											class="btn btn-lg btn-outline-golden">shop now </a>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<!-- End Hero Single Slider Item -->
				<!-- Start Hero Single Slider Item -->
				<div class="hero-single-slider-item swiper-slide">
					<!-- Hero Slider Image -->
					<div class="hero-slider-bg">
						<img src="assets/images/hero-slider/home-1/hero-slider-2.jpg"
							alt="">
					</div>
					<!-- Hero Slider Content -->
					<div class="hero-slider-wrapper">
						<div class="container">
							<div class="row">
								<div class="col-auto">
									<div class="hero-slider-content">
										<h4 class="subtitle">New collection</h4>
										<h2 class="title">
											Luxy Chairs <br> Design Award
										</h2>
										<a href="product-details-default.jsp"
											class="btn btn-lg btn-outline-golden">shop now </a>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<!-- End Hero Single Slider Item -->
			</div>

			<!-- If we need pagination -->
			<div class="swiper-pagination active-color-golden"></div>

			<!-- If we need navigation buttons -->
			<div class="swiper-button-prev d-none d-lg-block"></div>
			<div class="swiper-button-next d-none d-lg-block"></div>
		</div>
	</div>
	<!-- End Hero Slider Section-->


	<!-- Start Service Section -->
	<div class="service-promo-section section-top-gap-100">
		<div class="service-wrapper">
			<div class="container">
				<div class="row">
					<!-- Start Service Promo Single Item -->
					<div class="col-lg-3 col-sm-6 col-12">
						<div class="service-promo-single-item" data-aos="fade-up"
							data-aos-delay="0">
							<div class="image">
								<img src="assets/images/icons/service-promo-1.png" alt="">
							</div>
							<div class="content">
								<h6 class="title">FREE SHIPPING</h6>
								<p>Get 10% cash back, free shipping, free returns, and more
									at 1000+ top retailers!</p>
							</div>
						</div>
					</div>
					<!-- End Service Promo Single Item -->
					<!-- Start Service Promo Single Item -->
					<div class="col-lg-3 col-sm-6 col-12">
						<div class="service-promo-single-item" data-aos="fade-up"
							data-aos-delay="200">
							<div class="image">
								<img src="assets/images/icons/service-promo-2.png" alt="">
							</div>
							<div class="content">
								<h6 class="title">30 DAYS MONEY BACK</h6>
								<p>100% satisfaction guaranteed, or get your money back
									within 30 days!</p>
							</div>
						</div>
					</div>
					<!-- End Service Promo Single Item -->
					<!-- Start Service Promo Single Item -->
					<div class="col-lg-3 col-sm-6 col-12">
						<div class="service-promo-single-item" data-aos="fade-up"
							data-aos-delay="400">
							<div class="image">
								<img src="assets/images/icons/service-promo-3.png" alt="">
							</div>
							<div class="content">
								<h6 class="title">SAFE PAYMENT</h6>
								<p>Pay with the world’s most popular and secure payment
									methods.</p>
							</div>
						</div>
					</div>
					<!-- End Service Promo Single Item -->
					<!-- Start Service Promo Single Item -->
					<div class="col-lg-3 col-sm-6 col-12">
						<div class="service-promo-single-item" data-aos="fade-up"
							data-aos-delay="600">
							<div class="image">
								<img src="assets/images/icons/service-promo-4.png" alt="">
							</div>
							<div class="content">
								<h6 class="title">LOYALTY CUSTOMER</h6>
								<p>Card for the other 30% of their purchases at a rate of 1%
									cash back.</p>
							</div>
						</div>
					</div>
					<!-- End Service Promo Single Item -->
				</div>
			</div>
		</div>
	</div>
	<!-- End Service Section -->

	<!-- Start Banner Section -->
	<div class="banner-section section-top-gap-100 section-fluid">
		<div class="banner-wrapper">
			<div class="container-fluid">
				<div class="row mb-n6">

					<div class="col-lg-6 col-12 mb-6">
						<!-- Start Banner Single Item -->
						<div
							class="banner-single-item banner-style-1 banner-animation img-responsive"
							data-aos="fade-up" data-aos-delay="0">
							<div class="image">
								<img src="assets/images/banner/banner-style-1-img-1.jpg" alt="">
							</div>
							<div class="content">
								<h4 class="title">Mini rechargeable Table Lamp - E216</h4>
								<h5 class="sub-title">We design your home</h5>
								<a href="product-details-default.jsp"
									class="btn btn-lg btn-outline-golden icon-space-left"><span
									class="d-flex align-items-center">discover now <i
										class="ion-ios-arrow-thin-right"></i></span></a>
							</div>
						</div>
						<!-- End Banner Single Item -->
					</div>

					<div class="col-lg-6 col-12 mb-6">
						<div class="row mb-n6">
							<!-- Start Banner Single Item -->
							<div class="col-lg-6 col-sm-6 mb-6">
								<div
									class="banner-single-item banner-style-2 banner-animation img-responsive"
									data-aos="fade-up" data-aos-delay="0">
									<div class="image">
										<img src="assets/images/banner/banner-style-2-img-1.jpg"
											alt="">
									</div>
									<div class="content">
										<h4 class="title">
											Kitchen <br> utensils
										</h4>
										<a href="product-details-default.jsp" class="link-text"><span>Shop
												now</span></a>
									</div>
								</div>
							</div>
							<!-- End Banner Single Item -->
							<!-- Start Banner Single Item -->
							<div class="col-lg-6 col-sm-6 mb-6">
								<div
									class="banner-single-item banner-style-2 banner-animation img-responsive"
									data-aos="fade-up" data-aos-delay="200">
									<div class="image">
										<img src="assets/images/banner/banner-style-2-img-2.jpg"
											alt="">
									</div>
									<div class="content">
										<h4 class="title">
											Sofas and <br> Armchairs
										</h4>
										<a href="product-details-default.jsp" class="link-text"><span>Shop
												now</span></a>
									</div>
								</div>
							</div>
							<!-- End Banner Single Item -->
							<!-- Start Banner Single Item -->
							<div class="col-lg-6 col-sm-6 mb-6">
								<div
									class="banner-single-item banner-style-2 banner-animation img-responsive"
									data-aos="fade-up" data-aos-delay="0">
									<div class="image">
										<img src="assets/images/banner/banner-style-2-img-3.jpg"
											alt="">
									</div>
									<div class="content">
										<h4 class="title">
											Chair & Bar<br> stools
										</h4>
										<a href="product-details-default.jsp" class="link-text"><span>Shop
												now</span></a>
									</div>
								</div>
							</div>
							<!-- End Banner Single Item -->
							<!-- Start Banner Single Item -->
							<div class="col-lg-6 col-sm-6 mb-6">
								<div
									class="banner-single-item banner-style-2 banner-animation img-responsive"
									data-aos="fade-up" data-aos-delay="200">
									<div class="image">
										<img src="assets/images/banner/banner-style-2-img-4.jpg"
											alt="">
									</div>
									<div class="content">
										<h4>
											Interior <br> lighting
										</h4>
										<a href="product-details-default.jsp"><span>Shop
												now</span></a>
									</div>
								</div>
							</div>
							<!-- End Banner Single Item -->
						</div>
					</div>
				</div>

			</div>
		</div>
	</div>
	<!-- End Banner Section -->

	<!-- Start Product Default Slider Section -->
	<div
		class="product-default-slider-section section-top-gap-100 section-fluid">
		<!-- Start Section Content Text Area -->
		<div class="section-title-wrapper" data-aos="fade-up"
			data-aos-delay="0">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<div class="section-content-gap">
							<div class="secton-content">
								<h3 class="section-title">THE NEW ARRIVALS</h3>
								<p>Preorder now to receive exclusive deals & gifts</p>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>

		<!-- Start Section Content Text Area -->
		<div class="product-wrapper" data-aos="fade-up" data-aos-delay="200">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<div class="product-slider-default-2rows default-slider-nav-arrow">
							<!-- Slider main container -->
							<div class="swiper-container product-default-slider-4grid-2row">
								<!-- Additional required wrapper -->
								<div class="swiper-wrapper">
									<!-- Start Product Default Single Item -->
									<%
									DaoSanpham daosp = new DaoSanpham();
									ArrayList<sanpham> sp = daosp.selectALL();
									for (sanpham kq : sp) {
									%>
									<div
										class="product-default-single-item product-color--golden swiper-slide">
										<div class="image-box">
											<a
												href="chitietsanpham?id=<%=kq.getId_sanpham()%>&&iddm=<%=kq.getId_danhmuc()%>"
												class="image-link"> <img
												src="/javaweb_shop/imgupload/<%=kq.getImg()%>"
												style="height: 300px;" name="anh">
											</a>

											<div class="action-link">
												<%
												if (nguoi != null) {
												%>


												<form
													action="/javaweb_shop/website/addcart?idsp=<%=kq.getId_sanpham()%>"
													method="post">
													<input type="hidden" name="id"
														value="<%=nguoi.getId_user()%>"> <input
														type="hidden" name="idsp" value="<%=kq.getId_sanpham()%>">
													<input type="hidden" name="ten" value="<%=kq.getTen()%>">
													<input type="hidden" name="gia" value="<%=kq.getGia()%>">
													<input type="hidden" name="anh" value="<%=kq.getImg()%>">
													

													<button style="color: white;">Thêm Giỏ Hàng</button>

												</form>

												<%
												} else {
												%>
												<div class="action-link-left">


													<button style="color: white;"
														onclick="showLoginNotification()">Thêm Giỏ Hàng</button>
												</div>
												<%
												}
												%>




											</div>
										</div>
										<div class="content">
											<div class="content-left">
												<h6 class="title">
													<a href="product-details-default.jsp"><%=kq.getTen()%></a>
												</h6>
												<ul class="review-star">
													<li class="fill"><i class="ion-android-star"></i></li>
													<li class="fill"><i class="ion-android-star"></i></li>
													<li class="fill"><i class="ion-android-star"></i></li>
													<li class="fill"><i class="ion-android-star"></i></li>
													<li class="empty"><i class="ion-android-star"></i></li>
												</ul>
											</div>
											<div class="content-right">
												<span class="price"><%=kq.getGia()%></span>
											</div>

										</div>
									</div>

									<%
									}
									%>


									<!-- End Product Default Single Item -->
								</div>
							</div>
							<!-- If we need navigation buttons -->
							<div class="swiper-button-prev"></div>
							<div class="swiper-button-next"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- End Product Default Slider Section -->
	<div id="alertMessage" style="display: none;">${thongbaocartsai}</div>
	<script>
		// Lấy nội dung thông báo từ phần tử "alertMessage"
		var message = document.getElementById("alertMessage").textContent;

		// Kiểm tra xem thông báo có giá trị không rỗng
		if (message) {
			alert(message);
		}
	</script>
	<!-- Start Banner Section -->
	<div class="banner-section section-top-gap-100">
		<div class="container">
			<div class="row">
				<div class="col-xl-8 offset-xl-2">
					<!-- Start Banner Single Item -->
					<div
						class="banner-single-item banner-style-3 banner-animation img-responsive"
						data-aos="fade-up" data-aos-delay="0">
						<div class="image">
							<img class="img-fluid"
								src="assets/images/banner/banner-style-3-img-1.jpg" alt="">
						</div>
						<div class="content">
							<h3 class="title">Modern Furniture Basic Collection</h3>
							<h5 class="sub-title">We design your home more beautiful</h5>
							<a href="product-details-default.jsp"
								class="btn btn-lg btn-outline-golden icon-space-left"><span
								class="d-flex align-items-center">discover now <i
									class="ion-ios-arrow-thin-right"></i></span></a>
						</div>
					</div>
					<!-- End Banner Single Item -->
				</div>
			</div>
		</div>
	</div>


	<!-- Start Banner Section -->
	<div class="banner-section">
		<div class="banner-wrapper clearfix">
			<!-- Start Banner Single Item -->
			<div
				class="banner-single-item banner-style-4 banner-animation banner-color--golden float-left img-responsive"
				data-aos="fade-up" data-aos-delay="0">
				<div class="image">
					<img class="img-fluid"
						src="assets/images/banner/banner-style-4-img-1.jpg" alt="">
				</div>
				<a href="product-details-default.jsp" class="content">
					<div class="inner">
						<h4 class="title">Bar Stool</h4>
						<h6 class="sub-title">20 products</h6>
					</div> <span class="round-btn"><i class="ion-ios-arrow-thin-right"></i></span>
				</a>
			</div>
			<!-- End Banner Single Item -->
			<!-- Start Banner Single Item -->
			<div
				class="banner-single-item banner-style-4 banner-animation banner-color--golden float-left img-responsive"
				data-aos="fade-up" data-aos-delay="200">
				<div class="image">
					<img class="img-fluid"
						src="assets/images/banner/banner-style-4-img-2.jpg" alt="">
				</div>
				<a href="product-details-default.jsp" class="content">
					<div class="inner">
						<h4 class="title">Armchairs</h4>
						<h6 class="sub-title">20 products</h6>
					</div> <span class="round-btn"><i class="ion-ios-arrow-thin-right"></i></span>
				</a>
			</div>
			<!-- End Banner Single Item -->
			<!-- Start Banner Single Item -->
			<div
				class="banner-single-item banner-style-4 banner-animation banner-color--golden float-left img-responsive"
				data-aos="fade-up" data-aos-delay="400">
				<div class="image">
					<img class="img-fluid"
						src="assets/images/banner/banner-style-4-img-3.jpg" alt="">
				</div>
				<a href="product-details-default.jsp" class="content">
					<div class="inner">
						<h4 class="title">lighting</h4>
						<h6 class="sub-title">20 products</h6>
					</div> <span class="round-btn"><i class="ion-ios-arrow-thin-right"></i></span>
				</a>
			</div>
			<!-- End Banner Single Item -->
			<!-- Start Banner Single Item -->
			<div
				class="banner-single-item banner-style-4 banner-animation banner-color--golden float-left img-responsive"
				data-aos="fade-up" data-aos-delay="600">
				<div class="image">
					<img class="img-fluid"
						src="assets/images/banner/banner-style-4-img-4.jpg" alt="">
				</div>
				<a href="product-details-default.jsp" class="content">
					<div class="inner">
						<h4 class="title">Easy chairs</h4>
						<h6 class="sub-title">20 products</h6>
					</div> <span class="round-btn"><i class="ion-ios-arrow-thin-right"></i></span>
				</a>
			</div>
			<!-- End Banner Single Item -->
		</div>
	</div>
	<!-- End Banner Section -->

	<!-- Start Blog Slider Section -->
	<div
		class="blog-default-slider-section section-top-gap-100 section-fluid">
		<!-- Start Section Content Text Area -->
		<div class="section-title-wrapper" data-aos="fade-up"
			data-aos-delay="0">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<div class="section-content-gap">
							<div class="secton-content">
								<h3 class="section-title">THE LATEST BLOGS</h3>
								<p>Present posts in a best way to highlight interesting
									moments of your blog.</p>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
		<!-- Start Section Content Text Area -->
		<div class="blog-wrapper" data-aos="fade-up" data-aos-delay="200">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<div class="blog-default-slider default-slider-nav-arrow">
							<!-- Slider main container -->
							<div class="swiper-container blog-slider">
								<!-- Additional required wrapper -->
								<div class="swiper-wrapper">
									<!-- Start Product Default Single Item -->
									<div
										class="blog-default-single-item blog-color--golden swiper-slide">
										<div class="image-box">
											<a href="blog-single-sidebar-left.jsp" class="image-link">
												<img class="img-fluid"
												src="assets/images/blog/blog-grid-home-1-img-1.jpg" alt="">
											</a>
										</div>
										<div class="content">
											<h6 class="title">
												<a href="blog-single-sidebar-left.jsp">Blog Post One</a>
											</h6>
											<p>Donec vitae hendrerit arcu, sit amet faucibus nisl.
												Cras pretium arcu ex. Aenean posuere libero eu augue
												condimentum rhoncus. Praesent</p>
											<div class="inner">
												<a href="blog-single-sidebar-left.jsp"
													class="read-more-btn icon-space-left">Read More <span><i
														class="ion-ios-arrow-thin-right"></i></span></a>
												<div class="post-meta">
													<a href="#" class="date">24 Apr</a>
												</div>
											</div>
										</div>
									</div>
									<!-- End Product Default Single Item -->
									<!-- Start Product Default Single Item -->
									<div
										class="blog-default-single-item blog-color--golden swiper-slide">
										<div class="image-box">
											<a href="blog-single-sidebar-left.jsp" class="image-link">
												<img class="img-fluid"
												src="assets/images/blog/blog-grid-home-1-img-2.jpg" alt="">
											</a>
										</div>
										<div class="content">
											<h6 class="title">
												<a href="blog-single-sidebar-left.jsp">Blog Post Two</a>
											</h6>
											<p>Donec vitae hendrerit arcu, sit amet faucibus nisl.
												Cras pretium arcu ex. Aenean posuere libero eu augue
												condimentum rhoncus. Praesent</p>
											<div class="inner">
												<a href="#" class="read-more-btn icon-space-left">Read
													More <span><i class="ion-ios-arrow-thin-right"></i></span>
												</a>
												<div class="post-meta">
													<a href="blog-single-sidebar-left.jsp" class="date">24
														Apr</a>
												</div>
											</div>
										</div>
									</div>
									<!-- End Product Default Single Item -->
									<!-- Start Product Default Single Item -->
									<div
										class="blog-default-single-item blog-color--golden swiper-slide">
										<div class="image-box">
											<a href="blog-single-sidebar-left.jsp" class="image-link">
												<img class="img-fluid"
												src="assets/images/blog/blog-grid-home-1-img-3.jpg" alt="">
											</a>
										</div>
										<div class="content">
											<h6 class="title">
												<a href="blog-single-sidebar-left.jsp">Blog Post Three</a>
											</h6>
											<p>Donec vitae hendrerit arcu, sit amet faucibus nisl.
												Cras pretium arcu ex. Aenean posuere libero eu augue
												condimentum rhoncus. Praesent</p>
											<div class="inner">
												<a href="blog-single-sidebar-left.jsp"
													class="read-more-btn icon-space-left">Read More <span><i
														class="ion-ios-arrow-thin-right"></i></span></a>
												<div class="post-meta">
													<a href="#" class="date">24 Apr</a>
												</div>
											</div>
										</div>
									</div>
									<!-- End Product Default Single Item -->
									<!-- Start Product Default Single Item -->
									<div
										class="blog-default-single-item blog-color--golden swiper-slide">
										<div class="image-box">
											<a href="blog-single-sidebar-left.jsp" class="image-link">
												<img class="img-fluid"
												src="assets/images/blog/blog-grid-home-1-img-4.jpg" alt="">
											</a>
										</div>
										<div class="content">
											<h6 class="title">
												<a href="blog-single-sidebar-left.jsp">Blog Post Four</a>
											</h6>
											<p>Donec vitae hendrerit arcu, sit amet faucibus nisl.
												Cras pretium arcu ex. Aenean posuere libero eu augue
												condimentum rhoncus. Praesent</p>
											<div class="inner">
												<a href="blog-single-sidebar-left.jsp"
													class="read-more-btn icon-space-left">Read More <span><i
														class="ion-ios-arrow-thin-right"></i></span></a>
												<div class="post-meta">
													<a href="#" class="date">24 Apr</a>
												</div>
											</div>
										</div>
									</div>
									<!-- End Product Default Single Item -->
									<!-- Start Product Default Single Item -->
									<div
										class="blog-default-single-item blog-color--golden swiper-slide">
										<div class="image-box">
											<a href="blog-single-sidebar-left.jsp" class="image-link">
												<img class="img-fluid"
												src="assets/images/blog/blog-grid-home-1-img-5.jpg" alt="">
											</a>
										</div>
										<div class="content">
											<h6 class="title">
												<a href="blog-single-sidebar-left.jsp">Blog Post Five</a>
											</h6>
											<p>Donec vitae hendrerit arcu, sit amet faucibus nisl.
												Cras pretium arcu ex. Aenean posuere libero eu augue
												condimentum rhoncus. Praesent</p>
											<div class="inner">
												<a href="blog-single-sidebar-left.jsp"
													class="read-more-btn icon-space-left">Read More <span><i
														class="ion-ios-arrow-thin-right"></i></span></a>
												<div class="post-meta">
													<a href="#" class="date">24 Apr</a>
												</div>
											</div>
										</div>
									</div>
									<!-- End Product Default Single Item -->
									<!-- Start Product Default Single Item -->
									<div
										class="blog-default-single-item blog-color--golden swiper-slide">
										<div class="image-box">
											<a href="blog-single-sidebar-left.jsp" class="image-link">
												<img class="img-fluid"
												src="assets/images/blog/blog-grid-home-1-img-6.jpg" alt="">
											</a>
										</div>
										<div class="content">
											<h6 class="title">
												<a href="blog-single-sidebar-left.jsp">Blog Post Six</a>
											</h6>
											<p>Donec vitae hendrerit arcu, sit amet faucibus nisl.
												Cras pretium arcu ex. Aenean posuere libero eu augue
												condimentum rhoncus. Praesent</p>
											<div class="inner">
												<a href="blog-single-sidebar-left.jsp"
													class="read-more-btn icon-space-left">Read More <span><i
														class="ion-ios-arrow-thin-right"></i></span></a>
												<div class="post-meta">
													<a href="#" class="date">24 Apr</a>
												</div>
											</div>
										</div>
									</div>
									<!-- End Product Default Single Item -->
								</div>
							</div>
							<!-- If we need navigation buttons -->
							<div class="swiper-button-prev"></div>
							<div class="swiper-button-next"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- End Blog Slider Section -->

	<!-- Start Instagramr Section -->
	<div class="instagram-section section-top-gap-100 section-inner-bg">
		<div class="instagram-wrapper" data-aos="fade-up" data-aos-delay="0">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<div class="instagram-box">
							<div id="instagramFeed" class="instagram-grid clearfix">
								<a href="https://www.instagram.com/p/CCFOZKDDS6S/"
									target="_blank"
									class="instagram-image-link float-left banner-animation"><img
									src="assets/images/instagram/instagram-1.jpg" alt=""></a> <a
									href="https://www.instagram.com/p/CCFOYDNjWF5/" target="_blank"
									class="instagram-image-link float-left banner-animation"><img
									src="assets/images/instagram/instagram-2.jpg" alt=""></a> <a
									href="https://www.instagram.com/p/CCFOXH6D-zQ/" target="_blank"
									class="instagram-image-link float-left banner-animation"><img
									src="assets/images/instagram/instagram-3.jpg" alt=""></a> <a
									href="https://www.instagram.com/p/CCFOVcrDDOo/" target="_blank"
									class="instagram-image-link float-left banner-animation"><img
									src="assets/images/instagram/instagram-4.jpg" alt=""></a> <a
									href="https://www.instagram.com/p/CCFOUajjABP/" target="_blank"
									class="instagram-image-link float-left banner-animation"><img
									src="assets/images/instagram/instagram-5.jpg" alt=""></a> <a
									href="https://www.instagram.com/p/CCFOS2MDmjj/" target="_blank"
									class="instagram-image-link float-left banner-animation"><img
									src="assets/images/instagram/instagram-6.jpg" alt=""></a>
							</div>
							<div class="instagram-link">
								<h5>
									<a href="https://www.instagram.com/myfurniturecom/"
										target="_blank" rel="noopener noreferrer">HONOTEMPLATE</a>
								</h5>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- End Instagramr Section -->

	<jsp:include page="./system/footer.jsp"></jsp:include>
	<script>
		function showLoginNotification() {
			alert('Bạn cần đăng nhập để thêm vào giỏ hàng.');
			// Đoạn mã khác để chuyển người dùng đến trang đăng nhập có thể được thêm vào đây
		}
	</script>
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