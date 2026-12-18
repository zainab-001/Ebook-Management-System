<%@page import="java.util.List"%>
<%@page import="com.entity.User"%>
<%@page import="com.entity.Cart"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.CartDAOImpl"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Cart Page</title>
<%@include file="all_component/allCss.jsp"%>
</head>
<body>

	<%@include file="all_component/navbar.jsp"%>

	<!-- Redirect if not logged in -->
	<c:if test="${empty userobj}">
		<c:redirect url="login.jsp" />
	</c:if>

	<c:if test="${not empty succMsg }">
		<div class="alert alert-success" role="alert">${succMsg }</div>
		<c:remove var="succMsg" scope="session" />
	</c:if>

	<c:if test="${not empty failedMsg }">
		<div class="alert alert-danger text-center" role="alert">${failedMsg }</div>

		<c:remove var="failedMsg" scope="session" />
	</c:if>
	<div class="container">
		<div class="row p-2">

			<!-- LEFT SIDE : CART TABLE -->
			<div class="col-md-6">
				<div class="card bg-white">
					<div class="card-body">
						<h3 class="text-center text-success">Your Selected Item</h3>

						<table class="table table-striped">
							<thead>
								<tr>
									<th>Book Name</th>
									<th>Author</th>
									<th>Price</th>
									<th>Action</th>
								</tr>
							</thead>
							<tbody>

								<%
								User u = (User) session.getAttribute("userobj");

								CartDAOImpl dao = new CartDAOImpl(DBConnect.getConn());
								List<Cart> cart = dao.getBookByUser(u.getId());
								Double totalPrice = 0.00;
								for (Cart c : cart) {
									totalPrice = c.getTotalPrice();
								%>
								<tr>
									<th scope="row"><%=c.getBookName()%></th>
									<td><%=c.getAuthor()%></td>
									<td><%=c.getPrice()%></td>
									<td><a
										href="remove_book?bid=<%=c.getBid()%>&uid=<%=c.getUserId()%>&&cid=<%=c.getCid() %>"
										class="btn btn-danger btn-sm">Remove</a></td>
								</tr>


								<%
								}
								%>
								<tr>
									<td>Total Price</td>
									<td></td>
									<td></td>
									<td><%=totalPrice%></td>
								</tr>




							</tbody>
						</table>
					</div>
				</div>
			</div>

			<!-- RIGHT SIDE : USER DETAILS -->
			<div class="col-md-6">
				<div class="card">
					<div class="card-body">
						<h3 class="text-center text-success">Your Details for Order</h3>

						<form action="order" method="post"> 
						
						<input type="hidden" value="${userobj.id }" name="id">

							<div class="form-row">
								<div class="form-group col-md-6">
									<label>Name</label> <input type="text" name="username" class="form-control" value="${userobj.name }" required>
								</div>
								<div class="form-group col-md-6">
									<label>Email</label> <input type="email" name="email" class="form-control" value="${userobj.email }" required>
								</div>
							</div>

							<div class="form-row">
								<div class="form-group col-md-6">
									<label>Phone Number</label> <input name="phno" type="number"
										class="form-control" value="${userobj.phno }" required>
								</div>
								<div class="form-group col-md-6">
									<label>Address</label> <input name="address" type="text" class="form-control" required>
								</div>
							</div>

							<div class="form-row">
								<div class="form-group col-md-6">
									<label>Landmark</label> <input type="text" name="landmark" class="form-control">
								</div>
								<div class="form-group col-md-6">
									<label>City</label> <input type="text" name="city" class="form-control">
								</div>
							</div>

							<div class="form-row">
								<div class="form-group col-md-6">
									<label>State</label> <input type="text" name="state" class="form-control" required>
								</div>
								<div class="form-group col-md-6">
									<label>Pin Code</label> <input type="text" name="pincode"  class="form-control" required>
								</div>
							</div>

							<div class="form-group">
								<label>Payment Mode</label> <select class="form-control" name="payment">
									<option value="noselect">--Select--</option>
									<option value="COD">Cash On Delivery</option>
								</select>
							</div>

							<div class="text-center">
								<button class="btn btn-warning">Order Now</button>
								<a href="index.jsp" class="btn btn-success">Continue
									Shopping</a>
							</div>

						</form>

					</div>
				</div>
			</div>

		</div>
	</div>

</body>
</html>