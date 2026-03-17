<%@page import="Entity.Cart"%>
<%@page import="Entity.User"%>
<%@page import="Entity.sanpham"%>
<%@page import="Dao.DaoSanpham"%>
<%@page import="Entity.Danhmuc"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Dao.DaoDanhmuc"%>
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

<title>Chi Tiết Sản Phẩm</title>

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

	<!-- ...:::: Start Breadcrumb Section:::... -->
	<div class="breadcrumb-section breadcrumb-bg-color--golden">
		<div class="breadcrumb-wrapper">
			<div class="container-fluid">
				<div class="row">
					<div class="col-12">
						<h3 class="breadcrumb-title">Chi Tiết Sản Phẩm</h3>
						<div
							class="breadcrumb-nav breadcrumb-nav-color--black breadcrumb-nav-hover-color--golden">
							<nav aria-label="breadcrumb">
								<ul>
									<li><a href="index.jsp">Home</a></li>

									<li class="active" aria-current="page">Chi Tiết Sản Phẩm</li>
								</ul>
							</nav>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- ...:::: End Breadcrumb Section:::... -->
	<%
	String id = request.getParameter("id");
	int id_sp = Integer.parseInt(id);
	DaoSanpham daosp = new DaoSanpham();
	sanpham sp = daosp.selectByid_chitetsanpham(id_sp);
	%>
	<!-- Start Product Details Section -->
	<div class="product-details-section">
		<div class="container">
			<div class="row">

				<div class="col-xl-5 col-lg-6">
					<div class="product-details-gallery-area" data-aos="fade-up"
						data-aos-delay="0">
						<!-- Start Large Image -->
						<div
							class="product-large-image product-large-image-horaizontal swiper-container">
							<div class="swiper-wrapper">
								<div
									class="product-image-large-image swiper-slide zoom-image-hover img-responsive">
									<img src="/javaweb_shop/imgupload/<%=sp.getImg()%>" alt="">
								</div>

							</div>
						</div>
						<!-- End Large Image -->
						<!-- Start Thumbnail Image -->
						<div
							class="product-image-thumb product-image-thumb-horizontal swiper-container pos-relative mt-5">
							<div class="swiper-wrapper"></div>
							<!-- Add Arrows -->
							<div class="gallery-thumb-arrow swiper-button-next"></div>
							<div class="gallery-thumb-arrow swiper-button-prev"></div>
						</div>
						<!-- End Thumbnail Image -->
					</div>
				</div>
				<div class="col-xl-7 col-lg-6">
					<div class="product-details-content-area product-details--golden"
						data-aos="fade-up" data-aos-delay="200">
						<!-- Start  Product Details Text Area-->
						<div class="product-details-text">
							<h4 class="title"><%=sp.getTen()%></h4>
							<div class="d-flex align-items-center">
								<ul class="review-star">
									<li class="fill"><i class="ion-android-star"></i></li>
									<li class="fill"><i class="ion-android-star"></i></li>
									<li class="fill"><i class="ion-android-star"></i></li>
									<li class="fill"><i class="ion-android-star"></i></li>
									<li class="empty"><i class="ion-android-star"></i></li>
								</ul>

							</div>

							<div class="price">
								<span> Giá</span>:<%=sp.getGia()%></div>
							<p>
								<span>Mô Tả</span>:<%=sp.getMota()%></p>
						</div>
						<!-- End  Product Details Text Area-->
						<!-- Start Product Variable Area -->
						<div class="">

							<!-- Product Variable Single Item -->
							
									<%
									if (nguoi != null) {
									%>


									<form
										action="/javaweb_shop/website/addcart?idsp=<%=sp.getId_sanpham()%>"
										method="post">
										<input type="hidden" name="id" value="<%=nguoi.getId_user()%>">
										<input type="hidden" name="idsp"
											value="<%=sp.getId_sanpham()%>"> <input type="hidden"
											name="ten" value="<%=sp.getTen()%>"> <input
											type="hidden" name="gia" value="<%=sp.getGia()%>"> <input
											type="hidden" name="anh" value="<%=sp.getImg()%>">


										
										<button style="color: white;background-color: black;" class="form-control">Thêm Giỏ Hàng</button>

									</form>

									<%
									} else {
									%>
									<div class="product-add-to-cart-btn">


										<button style="color: white;background-color: black;" class="form-control">Thêm Giỏ Hàng</button>
									</div>
									<%
									}
									%>

							
							<!-- End  Product Details Meta Area-->
						</div>
						<br>
						<!-- End Product Variable Area -->

						<!-- Start  Product Details Catagories Area-->
						<div class="product-details-catagory mb-2">
							<span class="title">Danh Mục:</span>
							<ul>
								<%
								DaoDanhmuc daodanhmuc = new DaoDanhmuc();
								ArrayList<Danhmuc> list = daodanhmuc.selectALL();
								for (Danhmuc danhmuc : list) {
								%>

								<li><a
									href="/javaweb_shop/website/danhmuc?id=<%=danhmuc.getId_danhmuc()%>"><%=danhmuc.getTen()%></a></li>


								<%
								}
								%>

							</ul>
						</div>
						<!-- End  Product Details Catagories Area-->
						<!-- Start  Product Details Social Area-->
						<div class="product-details-social">
							<span class="title">SHARE THIS PRODUCT:</span>
							<ul>
								<li><a href="#"><i class="fa-brands fa-facebook"></i></a></li>
								<li><a href="#"><i class="fa-brands fa-x-twitter"></i></a></li>
								<li><a href="#"> <i class="fa-brands fa-instagram"></i></a></li>
								<li><a href="#"><i class="fa-brands fa-linkedin"></i></a></li>
							</ul>
						</div>
						<!-- End  Product Details Social Area-->
					</div>
				</div>

			</div>
		</div>
	</div>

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
								<h3 class="section-title">Sản Phẩm Cùng Loại</h3>

							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
		<!-- Start Section Content Text Area -->
		<div class="product-wrapper" data-aos="fade-up" data-aos-delay="0">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<div class="product-slider-default-1row default-slider-nav-arrow">
							<!-- Slider main container -->
							<div class="swiper-container product-default-slider-4grid-1row">
								<!-- Additional required wrapper -->
								<div class="swiper-wrapper">
									<!-- End Product Default Single Item -->
									<!-- Start Product Default Single Item -->
									<%
									String id2 = request.getParameter("id");
									String iddm = request.getParameter("iddm");
									int id_sp2 = Integer.parseInt(id2);
									int id_dm = Integer.parseInt(iddm);
									DaoSanpham daosp1 = new DaoSanpham();
									ArrayList<sanpham> sp1 = daosp.selectsanphamcungoai(id_dm, id_sp2);
									%>

									<%
									for (sanpham product : sp1) {
									%>
									<div
										class="product-default-single-item product-color--golden swiper-slide">
										<div class="image-box">
											<a
												href="chitietsanpham?id=<%=product.getId_sanpham()%>&&iddm=<%=product.getId_danhmuc()%>"
												class="image-link"> <img
												src="/javaweb_shop/imgupload/<%=product.getImg()%> "
												style="height: 300px" alt="">
											</a>
											<div class="action-link">
												<div class="action-link">
												<%
												if (nguoi != null) {
												%>


												<form action="/javaweb_shop/website/addcart?idsp=<%=product.getId_sanpham()%>" method="post">
													<input type="hidden" name="id"
														value="<%=nguoi.getId_user()%>"> <input
														type="hidden" name="idsp" value="<%=product.getId_sanpham()%>">
													<input type="hidden" name="ten" value="<%=product.getTen()%>">
													<input type="hidden" name="gia" value="<%=product.getGia()%>">
													<input type="hidden" name="anh" value="<%=product.getImg()%>">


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
										</div>
										<div class="content">
											<div class="content-left">
												<h6 class="title">
													<a href=""><%=product.getTen()%></a>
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
												<span class="price"><%=product.getGia()%></span>
											</div>
										</div>
									</div>
									<%
									}
									%>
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
	</div>

	<!-- End Product Default Slider Section -->
	<br>
	<br>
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