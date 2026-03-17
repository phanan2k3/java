<%@page import="java.util.ArrayList"%>
<%@page import="Model.KhachHang"%>
<%@page import="Dao.DaoKhachHang"%>
<%@page import="Model.TiemChung"%>
<%@page import="Dao.DaoTiemChung"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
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
	String giatrimakh = (String) request.getAttribute("giatrimakh");
	String giatriten = (String) request.getAttribute("giatriten");
	String giatriemail = (String) request.getAttribute("giatriemail");
	String giatrisodt = (String) request.getAttribute("giatrisodt");
	String giatridiachi = (String) request.getAttribute("giatridiachi");
	String giatringaysinh = (String) request.getAttribute("giatringaysinh");

	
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
	String loimakh = (String) request.getAttribute("loimakh");
	String loimalieuvx = (String) request.getAttribute("loimalieuvx");
	String loingaytiem = (String) request.getAttribute("loingaytiem");
 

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
	if (loimakh == null){
		loimakh = "";
	}
	if (loimalieuvx == null){
		loimalieuvx = "";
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
	if(loingaytiem == null){
		loingaytiem = "";
	}
	%>

	<div class="container khung mt-2 border">
		<form action="themthongtinfpt" method="post">
			<h3 class="text-center">Nhập Thông Tin Khách Hàng</h3>
			<div class="row  mt-3  ">
				<div class="col-6 ">
					<div class="khoi  ">
						<div class="row mb-4">
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Mã khách hàng:
								<span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="text" class="form-control" id="inputPassword3"
									name="ten" required="required" value="<%=giatrimakh%>">
							</div>
							<span class="red"><%=loiten%> </span> <span class="red"><%=loimakh%>
							</span>
						</div>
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
							<label for="inputPassword3" class="col-sm-4 col-form-label">Ngày
								Sinh: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="date" name="ngaytn" class="form-control"
									id="inputPassword3" required="required">
							</div>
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
								Tiêm Chủng: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<select class="form-select" aria-label="Default select example"
									name="matruong" required="required">
									<option selected="selected">Chọn Mã Khách Hàng</option>
									<%
									DaoKhachHang daokhachhang = new DaoKhachHang();
									ArrayList<KhachHang> list = daokhachhang.selectAll();
									for (KhachHang danhsach : list) {
									%>


									<option value="<%=danhsach.getMaKH()%>">
										<%=danhsach.getMaKH()%></option>


									<%
									}
									%>
								</select> <span class="red"><%=loimakh%> </span>
							</div>
						</div>

						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Mã
								LieuVX: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<select class="form-select" aria-label="Default select example"
									name="manganh" required="required">
									<option selected="selected">Chọn Mã Liệu VX</option>
									<%
									DaoTiemChung daonganh = new DaoTiemChung();
									ArrayList<TiemChung> listnganh = daonganh.selectAll();
									for (TiemChung danhsach : listnganh) {
									%>


									<option value="<%=danhsach.getMaLieuVX()%>">
										<%=danhsach.getMaLieuVX()%></option>


									<%
									}
									%>
								</select> <span class="red"><%=loimalieuvx%> </span>
							</div>
						</div>
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Ngày
								Tiêm: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="date" name="ngaytn" class="form-control"
									id="inputPassword3" required="required">
							</div>
						</div>
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Ngày
								Nhắc hẹn: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="date" name="ngaytn" class="form-control"
									id="inputPassword3" required="required">
							</div>
						</div>
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Sức khỏe sau tiêm: <span class="red">*</span>
							</label>
							<div class="col-sm-8">
								<input type="text" class="form-control" id="inputPassword3"
									name="loaitotnghiep">
							</div>
						</div>
						<div class="row mb-4">
							<label for="inputPassword3" class="col-sm-4 col-form-label">Ghi chú: <span class="red">*</span>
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
					<a href="list.jsp" class="btn btn-danger">Danh Sách Khachs Hàng</a> <a
						href="listcv.jsp" class="btn btn-dark">Danh Sách Khách Hàng
						Viên</a> <input type="reset" value="Nhập Lại"
						class="btn btn-secondary">
				</div>
			</div>


		</form>
	</div>
	<script type="text/javascript">
    // Kiểm tra xem có thông báo không
    <%if (thongBao != null && !thongBao.isEmpty()) {%>
        // Hiển thị thông báo bằng alert
        alert('<%=thongBao%>
		');
	<%}%>
		
	</script>
	<script src="./bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>