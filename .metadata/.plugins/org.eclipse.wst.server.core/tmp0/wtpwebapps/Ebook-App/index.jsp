<%@page import="com.DB.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EBOOK: INDEX</title>
<%@include file="all_component/allCss.jsp" %>

<style type="text/css">
.back-img {
	background: url("img/HinhAnh.jpeg");
	height: 50vh;
	width: 100%;
	background-repeat: no-repeat;
	background-size: cover;
}

.crd-ho:hover {
	background-color: #fcf7f7;
}
</style>
</head>
<body style="background-color: #f7f7f7;">
	<%@include file="all_component/navbar.jsp" %>
	
	<div class="container-fluid back-img">
		<h2 class="text-center text-danger">BaoChi Management System</h2>
	</div>

	
<!--  bat dau cai recent book-->

	<div class="container">
		<h3 class="text-center">Recent Book</h3>
		<div class="row">
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso1.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							<a href="" class="btn btn-danger btn-sm ml-2"><i class="fa-solid fa-cart-shopping"></i>Add Cart</a>
							<a href="" class="btn btn-success btn-sm ml-1">View Details</a>
							<a href="" class="btn btn-danger btn-sm ml-1">299k</a>
						</div>
					</div>
				</div>
			</div>
			
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso2.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							<a href="" class="btn btn-danger btn-sm ml-2">Add Cart</a>
							<a href="" class="btn btn-success btn-sm ml-1">View Details</a>
							<a href="" class="btn btn-danger btn-sm ml-1">299k</a>
						</div>
					</div>
				</div>
			</div>
			
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso3.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							<a href="" class="btn btn-danger btn-sm ml-2">Add Cart</a>
							<a href="" class="btn btn-success btn-sm ml-1">View Details</a>
							<a href="" class="btn btn-danger btn-sm ml-1">299k</a>
						</div>
					</div>
				</div>
			</div>
			
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso4.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							<a href="" class="btn btn-danger btn-sm ml-2">Add Cart</a>
							<a href="" class="btn btn-success btn-sm ml-1">View Details</a>
							<a href="" class="btn btn-danger btn-sm ml-1">299k</a>
						</div>
					</div>
				</div>
			</div>
			
		</div>
		<div class="text-center mt-1">
			<a herf="" class="btn btn-danger btn-sm text-white">View All</a>
		</div>
	</div>

<!--  ket thuc mot cai recent book-->

<hr>

<!--  bat dau cai new book-->

	<div class="container">
		<h3 class="text-center">New Book</h3>
		<div class="row">
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso5.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							<a href="" class="btn btn-danger btn-sm ml-2">Add Cart</a> <a
								href="" class="btn btn-success btn-sm ml-1">View Details</a> <a
								href="" class="btn btn-danger btn-sm ml-1">299k</a>
						</div>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso6.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							<a href="" class="btn btn-danger btn-sm ml-2">Add Cart</a> <a
								href="" class="btn btn-success btn-sm ml-1">View Details</a> <a
								href="" class="btn btn-danger btn-sm ml-1">299k</a>
						</div>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso7.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							<a href="" class="btn btn-danger btn-sm ml-2">Add Cart</a> <a
								href="" class="btn btn-success btn-sm ml-1">View Details</a> <a
								href="" class="btn btn-danger btn-sm ml-1">299k</a>
						</div>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso8.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							<a href="" class="btn btn-danger btn-sm ml-2">Add Cart</a> <a
								href="" class="btn btn-success btn-sm ml-1">View Details</a> <a
								href="" class="btn btn-danger btn-sm ml-1">299k</a>
						</div>
					</div>
				</div>
			</div>

		</div>
		<div class="text-center mt-1">
			<a herf="" class="btn btn-danger btn-sm text-white">View All</a>
		</div>
	</div>
	
<!--  ket thuc mot cai new book-->

<hr>


<!--  bat dau cai old book-->

	<div class="container">
		<h3 class="text-center">Old Book</h3>
		<div class="row">
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso9.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							 <a href="" class="btn btn-success btn-sm ml-5">View Details</a> 
							 <a href="" class="btn btn-danger btn-sm ml-1">299k</a>
								
						</div>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso10.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							<a href="" class="btn btn-success btn-sm ml-5">View Details</a> 
							<a href="" class="btn btn-danger btn-sm ml-1">299k</a>
						</div>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso3.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							 <a
								href="" class="btn btn-success btn-sm ml-5">View Details</a> <a
								href="" class="btn btn-danger btn-sm ml-1">299k</a>
						</div>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/tobaoso4.jpg"
							style="width: 150px; height: 200px" class="img-thumblin">
						<p>TO BAO CHI HAY</p>
						<p>VO GIA</p>
						<p>Categories:New</p>
						<div class="row">
							<a
								href="" class="btn btn-success btn-sm ml-5">View Details</a> <a
								href="" class="btn btn-danger btn-sm ml-1">299k</a>
						</div>
					</div>
				</div>
			</div>

		</div>
		<div class="text-center mt-1">
			<a herf="" class="btn btn-danger btn-sm text-white">View All</a>
		</div>
	</div>
	
<!--  ket thuc mot cai old book-->

<%@include file="all_component/footer.jsp" %>
</body>
</html>
