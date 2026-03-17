<%@page import="Entity.sanpham"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Dao.DaoSanpham"%>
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

<title>Danh Mục Sản Phẩm</title>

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
						<h3 class="breadcrumb-title">Danh Mục Sản Phẩm</h3>
						<div
							class="breadcrumb-nav breadcrumb-nav-color--black breadcrumb-nav-hover-color--golden">
							<nav aria-label="breadcrumb">
								<ul>
									<li><a href="index.jsp">Home</a></li>

									<li class="active" aria-current="page">Danh Mục</li>
								</ul>
							</nav>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- ...:::: End Breadcrumb Section:::... -->

	<!-- ...:::: Start Shop Section:::... -->
	<div class="shop-section">
		<div class="container">
			<div class="row flex-column-reverse flex-lg-row">
				<div class="col-lg-12">
					<!-- Start Shop Product Sorting Section -->
					<div class="shop-sort-section">
						<div class="container">
							<div class="row">
								<!-- Start Sort Wrapper Box -->
								<div
									class="sort-box d-flex justify-content-between align-items-md-center align-items-start flex-md-row flex-column"
									data-aos="fade-up" data-aos-delay="0">
									<!-- Start Sort tab Button -->
									<div class="sort-tablist d-flex align-items-center">
										<ul class="tablist nav sort-tab-btn">
											<li><a class="nav-link active" data-bs-toggle="tab"
												href="#layout-4-grid"><img
													src="assets/images/icons/bkg_grid.png" alt=""></a></li>
										
										</ul>

										<!-- Start Page Amount -->
										<div class="page-amount ml-2">
											<span>Danh Sách Sản Phẩm</span>
										</div>
										<!-- End Page Amount -->
									</div>
									<!-- End Sort tab Button -->
								</div>
								<!-- Start Sort Wrapper Box -->
							</div>
						</div>
					</div>
					<!-- End Section Content -->




					<!-- Start Tab Wrapper -->
					<div class="sort-product-tab-wrapper">
						<div class="container">
							<div class="row">
								<div class="col-12">
									<div class="tab-content">
										<!-- Start Grid View Product -->
										<div class="tab-pane active show sort-layout-single"
											id="layout-4-grid">
											<div class="row">
												<%
												String id = request.getParameter("id");
												int id_dm = Integer.parseInt(id);
												DaoSanpham daosp = new DaoSanpham();
												ArrayList<sanpham> sp = daosp.selectByiddanhmucindex(id_dm);
												for (sanpham kq : sp) {
												%>

												<div class="col-xl-3 col-lg-4 col-sm-6 col-12">
													<!-- Start Product Default Single Item -->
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
																		type="hidden" name="idsp"
																		value="<%=kq.getId_sanpham()%>"> <input
																		type="hidden" name="ten" value="<%=kq.getTen()%>">
																	<input type="hidden" name="gia"
																		value="<%=kq.getGia()%>"> <input type="hidden"
																		name="anh" value="<%=kq.getImg()%>">


																	<button style="color: white;">Thêm Giỏ Hàng</button>

																</form>

																<%
																} else {
																%>
																<div class="action-link-left">


																	<button style="color: white;"
																		onclick="showLoginNotification()">Thêm Giỏ
																		Hàng</button>
																</div>
																<%
																}
																%>



																
															</div>
														</div>
														<div class="content">
															<div class="content-left">
																<h6 class="title">
																	<a href="chitietsanpham.jsp"><%=kq.getTen()%></a>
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
													<!-- End Product Default Single Item -->
												</div>
												<%
												}
												%>


											</div>
										</div>
										<!-- End Grid View Product -->
										<!-- Start List View Product -->
								
										<!-- End List View Product -->
									</div>
								</div>
							</div>
						</div>
					</div>
					<!-- End Tab Wrapper -->

					<!-- Start Pagination -->
					<div class="page-pagination text-center" data-aos="fade-up"
						data-aos-delay="0">
						<ul>
							<li><a class="active" href="#">1</a></li>
							<li><a href="#">2</a></li>
							<li><a href="#">3</a></li>
							<li><a href="#"><i class="ion-ios-skipforward"></i></a></li>
						</ul>
					</div>
					<!-- End Pagination -->
				</div>
				<!-- End Shop Product Sorting Section  -->
			</div>
		</div>
	</div>
	<!-- ...:::: End Shop Section:::... -->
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