<%@page import="Model.Nganh"%>
<%@page import="Dao.DaoNganh"%>
<%@page import="Model.Truong"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Dao.DaoTruong"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Trang Chủ</title>
<link rel="stylesheet" href="./bootstrap/css/bootstrap.min.css">
<link rel="stylesheet" href="./assets/style.cs">
<style>
.khung {
	height: auto;
	background-color: #DDDDDD;
}

.red {
	color: red;
}
</style>
</head>

<body>
	<%
	String thongBao = (String) request.getAttribute("thongbao");
	String cmnd = (String) request.getAttribute("giatricmnd");
	String giatriten = (String) request.getAttribute("giatriten");
	String giatriemail = (String) request.getAttribute("giatriemail");
	String giatrisodt = (String) request.getAttribute("giatrisodt");
	String giatridiachi = (String) request.getAttribute("giatridiachi");

	String loicmnd = (String) request.getAttribute("loicmnd");
	String loicmndnhap12 = (String) request.getAttribute("loicmndnhap12");
	String loicmndnhapchu = (String) request.getAttribute("loicmndnhapchu");
	String loiten = (String) request.getAttribute("loiten");
	String loitenchuaso = (String) request.getAttribute("loitenchuaso");
	String loiemail = (String) request.getAttribute("loiemail");
	String loiemailtrong = (String) request.getAttribute("loiemailtrong");
	String loisodthtrong = (String) request.getAttribute("loisodthtrong");
	String loisodth = (String) request.getAttribute("loisodth");
	String loidiachibotrong = (String) request.getAttribute("loidiachibotrong");
	String loidiachicoso = (String) request.getAttribute("loidiachicoso");
	String loimanganh = (String) request.getAttribute("loimanganh");
	String loimatruong = (String) request.getAttribute("loimatruong");


	if (loicmnd == null) {
		loicmnd = "";
	}
	if (loicmndnhap12 == null) {
		loicmndnhap12 = "";
	}
	if (loicmndnhapchu == null) {
		loicmndnhapchu = "";
	}
	if (cmnd == null) {
		cmnd = "";
	}
	if (loiten == null) {
		loiten = "";
	}
	if (loitenchuaso == null) {
		loitenchuaso = "";
	}
	if (loiemail == null) {
		loiemail = "";
	}
	if (loiemailtrong == null) {
		loiemailtrong = "";
	}
	if (loisodthtrong == null) {
		loisodthtrong = "";
	}
	if (loisodth == null) {
		loisodth = "";
	}
	if (loidiachibotrong == null) {
		loidiachibotrong = "";
	}
	if (loidiachicoso == null) {
		loidiachicoso = "";
	}
	if (loimanganh == null) {
		loimanganh = "";
	}
	if (loimatruong == null) {
		loimatruong = "";
	}
	if (giatriemail == null) {
		giatriemail = "";
	}
	if (giatrisodt == null) {
		giatrisodt = "";
	}
	if (giatridiachi == null) {
		giatridiachi = "";
	}
	if (giatriten == null) {
		giatriten = "";
	}
	%>
	<div class="container khung mt-2 border">
		<form action="themthongtinfpt" method="post">
			<h3 class="text-center">Nhập Thông Tin Sinh Viên</h3>
			<div class="row  mt-3  ">
				<div class="col-6 ">
					<div class="khoi  ">
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Số
								CMND: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="text" class="form-control" id="inputEmail3"
									name="cmnd" value="<%=cmnd%>" required="required">
							</div>
							<span class="red"><%=loicmnd%> </span> <span class="red"><%=loicmndnhap12%>
							</span> <span class="red"><%=loicmndnhapchu%> </span>
						</div>
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Họ
								Và Tên: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="text" class="form-control" id="inputPassword3"
									name="ten" required="required" value="<%=giatriten%>">
							</div>
							<span class="red"><%=loiten%> </span> <span class="red"><%=loitenchuaso%>
							</span>
						</div>
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Email:
								<span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="email" class="form-control" id="inputPassword3"
									name="email" required="required" value="<%=giatriemail%>">
							</div>
							<span class="red"><%=loiemail%> <span class="red"><%=loiemailtrong%>
						</div>
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Số
								ĐT: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="text" class="form-control" id="inputPassword3"
									name="sodt" required="required" value="<%=giatrisodt%>">
							</div>
							<span class="red"><%=loisodthtrong%> </span> <span class="red"><%=loisodth%>
							</span>
						</div>
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Địa
								Chỉ: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="text" class="form-control" id="inputPassword3"
									name="diachi" value="<%=giatridiachi%>">
							</div>
							<span class="red"><%=loidiachibotrong%> </span> <span class="red"><%=loidiachicoso%>
							</span>
						</div>
					</div>
				</div>
				<div class="col-6">
					<div class="khoi">
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Mã
								Trường: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<select class="form-select" aria-label="Default select example"
									name="matruong" required="required">
									<option selected="selected" >Chọn
										Mã Trường</option>
									<%
									DaoTruong daotruong = new DaoTruong();
									ArrayList<Truong> list = daotruong.selectAll();
									for (Truong danhsach : list) {
									%>


									<option value="<%=danhsach.getMaTruong()%>">
										<%=danhsach.getMaTruong()%></option>


									<%
									}
									%>
								</select>
									<span class="red"><%=loimatruong%> </span> 
							</div>
						</div>

						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Mã
								Ngành: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<select class="form-select" aria-label="Default select example"
									name="manganh" required="required">
									<option selected="selected" >Chọn
										Mã Ngành</option>
									<%
									DaoNganh daonganh = new DaoNganh();
									ArrayList<Nganh> listnganh = daonganh.selectAll();
									for (Nganh danhsach : listnganh) {
									%>


									<option value="<%=danhsach.getMaNganh()%>">
										<%=danhsach.getMaNganh()%></option>


									<%
									}
									%>
								</select>
									<span class="red"><%=loimanganh%> </span> 
							</div>
						</div>
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Hệ
								Tốt Nghiệp: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="text" class="form-control" id="inputPassword3"
									name="hetotnghiep">
							</div>
						</div>
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Ngày
								Tốt Nghiệp: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="date" name="ngaytn" class="form-control"
									id="inputPassword3" required="required">
							</div>
						</div>
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Loại
								Tốt Nghiệp: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="text" class="form-control" id="inputPassword3"
									name="loaitotnghiep">
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="row mt-3">
				<div class="col-sm-12 position-relative">
					<div class="position-absolute top-50 start-50 translate-middle">
						<button class="btn btn-primary " type="submit">Thêm Thông
							Tin</button>
					</div>

				</div>
			</div>
			<div class="row mt-5">
				<div class="col-6">
					<a href="list.jsp" class="btn btn-danger">Danh Sách Sinh Viên</a> <a
						href="listcv.jsp" class="btn btn-dark">Danh Sách Việc Làm Sinh Viên</a>
					<input type="reset" value="Nhập Lại" class="btn btn-secondary">
				</div>
			</div>


		</form>
	</div>
<script type="text/javascript">
    // Kiểm tra xem có thông báo không
    <% if (thongBao != null && !thongBao.isEmpty()) { %>
        // Hiển thị thông báo bằng alert
        alert('<%= thongBao %>');
    <% } %>
</script>
	<script src="./bootstrap/js/bootstrap.bundle.min.js"></script>
</body>

</html>