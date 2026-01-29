<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Register</title>
	<link rel="stylesheet" href="style.css">
</head>
<body>
	<div class="container">
		<div class="screen">
			<div class="screen__content">
				<form class="login" action="RegisterServlet">
					<div class="login__field">
						<i class="login__icon fas fa-user"></i>
						<input type="text" class="login__input" placeholder="User name / Email" name="username">
					</div>
					<div class="login__field">
						<i class="login__icon fas fa-user"></i>
						<input type="email" class="login__input" placeholder="Enter your email" name="email">
					</div>
					
					<div class="login__field">
						<i class="login__icon fas fa-lock"></i>
						<input type="password" class="login__input" placeholder="Create Password" name="pass">
					</div>
					<button class="button login__submit">
						<span class="button__text">Register Now</span>
						<i class="button__icon fas fa-chevron-right"></i>
					</button>
					<br>	
				<h3 style="color:#e1eaf0; margin-left:10vmin; width:100%;">Already have an account ? </h3>	
					<button class="button login__submit" style="width:18vmin; padding-left:3vmin; margin-left: 30vmin; height :3vmin;">
						<span class="button__text"><a href="login.html" style="text-decoration:none;">Login -></a></span>
						<i class="button__icon fas fa-chevron-right"></i>
					</button>			
				</form>
			<% 
			    if (request.getParameter("status") != null && request.getParameter("status").equals("fail")) {
			%>
			    <p style="color:red;">Something went wrong , please try again</p>
			<%
			    }
			%>
			</div>
			<div class="screen__background">
				<span class="screen__background__shape screen__background__shape4"></span>
				<span class="screen__background__shape screen__background__shape3"></span>		
				<span class="screen__background__shape screen__background__shape2"></span>
				<span class="screen__background__shape screen__background__shape1"></span>
			</div>		
		</div>
	</div>
</body>
</html>