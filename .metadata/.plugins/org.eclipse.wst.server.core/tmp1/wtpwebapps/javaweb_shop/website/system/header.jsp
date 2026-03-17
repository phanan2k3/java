<%@page import="Entity.Cart"%>
<%@page import="Dao.DaoCart"%>
<%@page import="Entity.User"%>
<%@page import="Entity.Danhmuc"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Dao.DaoDanhmuc"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
User nguoi = (User) session.getAttribute("khachhang");
%>
<%
ArrayList<Cart> danhsachcartsession = (ArrayList<Cart>) session.getAttribute("danhsachcart_session");
//List<Cart> danhsachsp = null;
if (danhsachcartsession != null) {

	request.setAttribute("danhsachcart", danhsachcartsession);
}
%>

<header class="header-section d-none d-xl-block">
	<div class="header-wrapper">
		<div
			class="header-bottom header-bottom-color--golden section-fluid sticky-header sticky-color--golden">
			<div class="container-fluid">
				<div class="row">
					<div
						class="col-12 d-flex align-items-center justify-content-between">

						<div class="header-logo">
							<div class="logo">
								<a href="index.jsp"><img
									src="assets/images/logo/logo_black.png" alt=""></a>
							</div>
						</div>

						<div class="main-menu menu-color--black menu-hover-color--golden">
							<nav>
								<ul>
									<li class="has-dropdown"><a class="active main-menu-link"
										href="">Danh Mục <i class="fa fa-angle-down"></i></a>
										<ul class="sub-menu">
											<%
											DaoDanhmuc daodanhmuc = new DaoDanhmuc();
											ArrayList<Danhmuc> list = daodanhmuc.selectALL();
											for (Danhmuc danhmuc : list) {
											%>

											<li><a
												href="/javaweb_shop/website/danhmuc.jsp?id=<%=danhmuc.getId_danhmuc()%>"><%=danhmuc.getTen()%></a></li>


											<%
											}
											%>

										</ul></li>



									<li class="has-dropdown"><a href=""> <i
											class="fa-solid fa-user"></i> <i class="fa fa-angle-down"></i>
									</a>

										<ul class="sub-menu">
											<li><a href="login.jsp">Đăng Nhập</a></li>
											<li><a href="/javaweb_shop/website/dangxuat">Đăng
													Xuất</a></li>
											<li><a href="taikhoan.jsp">Tài Khoản</a></li>
										</ul></li>
									<li class="mega-menu-item"><a href="#"
										class="mega-menu-item-title">Liên Hệ</a></li>

									<li>

										<form class="d-flex" method="post "
											action="/javaweb_shop/website/timkiemsp.jsp">
											<input class="form-control mr-5 " type="search"
												placeholder="Tìm Kiếm" name="tukhoa">
											<button type="submit" class="btn btn-primary">
												<i class="fas fa-search"></i>
											</button>
										</form>
									</li>
									<li><c:if test="${not empty sessionScope.khachhang}">
											<!-- Hiển thị thông tin khách hàng khi phiên (session) có dữ liệu -->

											<p>Hi: ${sessionScope.khachhang.email}</p>
										</c:if></li>



								</ul>
							</nav>
						</div>
						<%
						DaoCart cart = new DaoCart();
						int soluong = 0; // Default value in case nguoi is null

						if (nguoi != null) {
							soluong = cart.demsoluong(nguoi.getId_user());
						}
						%>

						<ul
							class="header-action-link action-color--black action-hover-color--golden">
							<li><a href="/javaweb_shop/website/carttc.jsp"> <i
									class="fa-solid fa-cart-shopping"></i> <span class="item-count">
										<c:choose>
											<c:when test="${not empty danhsachcart}">
							                        ${danhsachcart.size()}
							                    </c:when>
										  <c:otherwise>
							                        
							                    </c:otherwise>
										</c:choose>
								</span>
							</a></li>
						</ul>
						


					</div>
				</div>
			</div>
		</div>
	</div>
</header>

<div
	class="mobile-header mobile-header-bg-color--golden section-fluid d-lg-block d-xl-none">
	<div class="container">
		<div class="row">
			<div class="col-12 d-flex align-items-center justify-content-between">

				<div class="mobile-header-left">
					<ul class="mobile-menu-logo">
						<li><a href="index.jsp">
								<div class="logo">
									<img src="assets/images/logo/logo_black.png" alt="">
								</div>
						</a></li>
					</ul>
				</div>

				<div class="mobile-right-side">
					<ul
						class="header-action-link action-color--black action-hover-color--golden">
						<li><a href="#search"> <i class="icon-magnifier"></i>
						</a></li>
						<li><a href="#offcanvas-wishlish" class="offcanvas-toggle">
								<i class="icon-heart"></i> <span class="item-count">3</span>
						</a></li>
						<li><a href="#offcanvas-add-cart" class="offcanvas-toggle">
								<i class="icon-bag"></i> <span class="item-count">3</span>
						</a></li>
						<li><a href="#mobile-menu-offcanvas"
							class="offcanvas-toggle offside-menu"> <i class="icon-menu"></i>
						</a></li>
					</ul>
				</div>

			</div>
		</div>
	</div>
</div>

<div id="mobile-menu-offcanvas"
	class="offcanvas offcanvas-rightside offcanvas-mobile-menu-section">

	<div class="offcanvas-header text-right">
		<button class="offcanvas-close">
			<i class="ion-android-close"></i>
		</button>
	</div>
	<div class="offcanvas-mobile-menu-wrapper">

		<div class="mobile-menu-bottom">

			<div class="offcanvas-menu">
				<ul>
					<li><a href="#"><span>Home</span></a>
						<ul class="mobile-sub-menu">
							<li><a href="index.jsp">Home 1</a></li>
							<li><a href="index-2.jsp">Home 2</a></li>
							<li><a href="index-3.jsp">Home 3</a></li>
							<li><a href="index-4.jsp">Home 4</a></li>
						</ul></li>
					<li><a href="#"><span>Shop</span></a>
						<ul class="mobile-sub-menu">
							<li><a href="#">Shop Layout</a>
								<ul class="mobile-sub-menu">
									<li><a href="danhmuc.jsp">Grid Left Sidebar</a></li>
									<li><a href="shop-grid-sidebar-right.jsp">Grid Right
											Sidebar</a></li>
									<li><a href="shop-full-width.jsp">Full Width</a></li>
									<li><a href="shop-list-sidebar-left.jsp">List Left
											Sidebar</a></li>
									<li><a href="shop-list-sidebar-right.jsp">List Right
											Sidebar</a></li>
								</ul></li>
						</ul>
						<ul class="mobile-sub-menu">
							<li><a href="#">Shop Pages</a>
								<ul class="mobile-sub-menu">
									<li><a href="cart.jsp">Cart</a></li>
									<li><a href="empty-cart.jsp">Empty Cart</a></li>
									<li><a href="wishlist.jsp">Wishlist</a></li>
									<li><a href="compare.jsp">Compare</a></li>
									<li><a href="checkout.jsp">Checkout</a></li>
									<li><a href="login.jsp">Login</a></li>
									<li><a href="my-account.jsp">My Account</a></li>
								</ul></li>
						</ul>
						<ul class="mobile-sub-menu">
							<li><a href="#">Product Single</a>
								<ul class="mobile-sub-menu">
									<li><a href="product-details-default.jsp">Product
											Default</a></li>
									<li><a href="product-details-variable.jsp">Product
											Variable</a></li>
									<li><a href="product-details-affiliate.jsp">Product
											Referral</a></li>
									<li><a href="product-details-group.jsp">Product Group</a></li>
									<li><a href="product-details-single-slide.jsp">Product
											Slider</a></li>
									<li><a href="product-details-tab-left.jsp">Product Tab
											Left</a></li>
									<li><a href="product-details-tab-right.jsp">Product
											Tab Right</a></li>
									<li><a href="product-details-gallery-left.jsp">Product
											Gallery Left</a></li>
									<li><a href="product-details-gallery-right.jsp">Product
											Gallery Right</a></li>
									<li><a href="product-details-sticky-left.jsp">Product
											Sticky Left</a></li>
									<li><a href="product-details-sticky-right.jsp">Product
											Sticky right</a></li>
								</ul></li>
						</ul></li>
					<li><a href="#"><span>Blogs</span></a>
						<ul class="mobile-sub-menu">
							<li><a href="#">Blog Grid</a>
								<ul class="mobile-sub-menu">
									<li><a href="blog-grid-sidebar-left.jsp">Blog Grid
											Sidebar left</a></li>
									<li><a href="blog-grid-sidebar-right.jsp">Blog Grid
											Sidebar Right</a></li>
								</ul></li>
							<li><a href="blog-full-width.jsp">Blog Full Width</a></li>
							<li><a href="#">Blog List</a>
								<ul class="mobile-sub-menu">
									<li><a href="blog-list-sidebar-left.jsp">Blog List
											Sidebar left</a></li>
									<li><a href="blog-list-sidebar-right.jsp">Blog List
											Sidebar Right</a></li>
								</ul></li>
							<li><a href="#">Blog Single</a>
								<ul class="mobile-sub-menu">
									<li><a href="blog-single-sidebar-left.jsp">Blog Single
											Sidebar left</a></li>
									<li><a href="blog-single-sidebar-right.jsp">Blog
											Single Sidebar Right</a></li>
								</ul></li>
						</ul></li>
					<li><a href="#"><span>Pages</span></a>
						<ul class="mobile-sub-menu">
							<li><a href="faq.jsp">Frequently Questions</a></li>
							<li><a href="privacy-policy.jsp">Privacy Policy</a></li>
							<li><a href="404.jsp">404 Page</a></li>
						</ul></li>
					<li><a href="about-us.jsp">About Us</a></li>
					<li><a href="contact-us.jsp">Contact Us</a></li>
				</ul>
			</div>
		</div>
		<div class="mobile-contact-info">
			<div class="logo">
				<a href="index.jsp"><img src="assets/images/logo/logo_white.png"
					alt=""></a>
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
				<li><a href="wishlist.jsp">Wishlist</a></li>
				<li><a href="cart.jsp">Cart</a></li>
				<li><a href="checkout.jsp">Checkout</a></li>
			</ul>
		</div>


	</div>
</div>
<div id="offcanvas-about"
	class="offcanvas offcanvas-rightside offcanvas-mobile-about-section">

	<div class="offcanvas-header text-right">
		<button class="offcanvas-close">
			<i class="ion-android-close"></i>
		</button>
	</div>
	<div class="mobile-contact-info">
		<div class="logo">
			<a href="index.jsp"><img src="assets/images/logo/logo_white.png"
				alt=""></a>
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
			<li><a href="wishlist.jsp">Wishlist</a></li>
			<li><a href="cart.jsp">Cart</a></li>
			<li><a href="checkout.jsp">Checkout</a></li>
		</ul>
	</div>

</div>
