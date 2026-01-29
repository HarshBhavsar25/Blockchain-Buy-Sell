<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Login</title>
	<link rel="stylesheet" href="style.css">
</head>
<body>
	<div class="container">
		<div class="screen">
			<div class="screen__content">
			
				<form class="login" action="LoginServlet2" method="get">
					<div class="login__field">
						<i class="login__icon fas fa-user"></i>
						<input type="text" class="login__input" placeholder="User name / Email" name="usname">
					</div>
					<div class="login__field">
						<i class="login__icon fas fa-lock"></i>
						<input type="password" class="login__input" placeholder="Password" name="pass">
					</div>
					<button class="button login__submit">
						<span class="button__text">Log In Now</span>
						<i class="button__icon fas fa-chevron-right"></i>
					</button>
					<br><br>	
			<% 
			if (request.getParameter("status") != null && request.getParameter("status").equals("success")) {
			%>
				<p style="color: green; font-weight:900;"> Registration Success , please log in...</p>
			<%
	               }
		    %> 
		    
		    <% 
			if (request.getParameter("status") != null && request.getParameter("status").equals("fail")) {
			%>
				<p style="color: red; font-weight:900;"> Incorrect username or password, please try agains</p>
			<%
	               }
		    %> 			
				</form>
			
				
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