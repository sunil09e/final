<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration - EcoCycle</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
	background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)),
		url('https://images.unsplash.com/photo-1587332063218-72c71c0e6d0b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80');
	background-size: cover;
	background-position: center;
	color: #fff;
	line-height: 1.6;
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 20px;
}

.container {
	max-width: 1200px;
	margin: 0 auto;
	width: 100%;
}

.logo {
	text-align: center;
	margin-bottom: 20px;
}

.logo i {
	font-size: 3rem;
	color: #4CAF50;
	margin-bottom: 10px;
}

.logo h1 {
	font-size: 2.5rem;
	font-weight: 700;
	margin-bottom: 5px;
}

.tagline {
	font-size: 1.2rem;
	opacity: 0.9;
	margin-bottom: 30px;
}

.registration-container {
	display: flex;
	justify-content: center;
	align-items: center;
}

.registration-card {
	background: rgba(255, 255, 255, 0.1);
	backdrop-filter: blur(10px);
	border-radius: 15px;
	padding: 40px;
	width: 100%;
	max-width: 500px;
	box-shadow: 0 15px 30px rgba(0, 0, 0, 0.3);
	border: 1px solid rgba(255, 255, 255, 0.2);
}

.registration-header {
	text-align: center;
	margin-bottom: 30px;
}

.registration-header h2 {
	font-size: 2.2rem;
	margin-bottom: 10px;
	color: #4CAF50;
}

.registration-header p {
	opacity: 0.9;
	font-size: 1.1rem;
}

.form-group {
	margin-bottom: 25px;
	position: relative;
}

.form-group i {
	position: absolute;
	left: 15px;
	top: 50%;
	transform: translateY(-50%);
	color: #4CAF50;
	font-size: 1.2rem;
}

.form-group input {
	width: 100%;
	padding: 15px 15px 15px 50px;
	border: none;
	border-radius: 50px;
	background: rgba(255, 255, 255, 0.15);
	color: white;
	font-size: 1rem;
	transition: all 0.3s ease;
	border: 1px solid rgba(255, 255, 255, 0.1);
}

.form-group input:focus {
	outline: none;
	background: rgba(255, 255, 255, 0.2);
	border-color: #4CAF50;
	box-shadow: 0 0 0 2px rgba(76, 175, 80, 0.3);
}

.form-group input::placeholder {
	color: rgba(255, 255, 255, 0.7);
}

.btn {
	display: block;
	width: 100%;
	padding: 15px;
	background: #4CAF50;
	color: white;
	border: none;
	border-radius: 50px;
	font-size: 1.1rem;
	font-weight: 600;
	cursor: pointer;
	transition: background 0.3s ease, transform 0.2s ease;
	margin-bottom: 20px;
}

.btn:hover {
	background: #45a049;
	transform: translateY(-2px);
}

.login-link {
	text-align: center;
	margin-top: 25px;
}

.login-link a {
	color: #4CAF50;
	text-decoration: none;
	font-weight: 600;
	transition: color 0.3s ease;
	display: inline-flex;
	align-items: center;
	gap: 5px;
}

.login-link a:hover {
	color: #45a049;
	text-decoration: underline;
}

.benefits {
	margin-top: 30px;
	padding-top: 25px;
	border-top: 1px solid rgba(255, 255, 255, 0.2);
}

.benefits h3 {
	margin-bottom: 15px;
	font-size: 1.3rem;
	color: #4CAF50;
}

.benefits ul {
	list-style-type: none;
}

.benefits li {
	margin-bottom: 10px;
	display: flex;
	align-items: center;
	gap: 10px;
}

.benefits i {
	color: #4CAF50;
}

@media ( max-width : 576px) {
	.registration-card {
		padding: 30px 20px;
	}
	.registration-header h2 {
		font-size: 1.8rem;
	}
	.logo h1 {
		font-size: 2rem;
	}
}
</style>
</head>
<body>
	<div class="container">
		<div class="logo">
			<i class="fas fa-recycle"></i>
			<h1>EcoCycle</h1>
			<div class="tagline">Transforming Plastic Waste into Resources</div>
		</div>

		<div class="registration-container">
			<div class="registration-card">
				<div class="registration-header">
					<h2>Create Your Account</h2>
					<p>Join our recycling community and make a difference</p>
				</div>

				<form action="userReg" method="post">
					<div class="form-group">
						<i class="fas fa-user"></i> <input type="text" name="username"
							placeholder="Enter username" required>
					</div>

					<div class="form-group">
						<i class="fas fa-envelope"></i> <input type="email"
							name="usermail" placeholder="Enter email address" required>
					</div>

					<div class="form-group">
						<i class="fas fa-phone"></i>
                        <input type="text" name="contact" placeholder="Enter Contact " required>
					</div>
					<div class="form-group">
						<i class="fas fa-map-marker-alt"></i> <input type="text"
							name="userlocation" placeholder="Enter your location" required>
					</div>

					<div class="form-group">
						<i class="fas fa-map-marker-alt"></i> <input type="text"
							name="address" placeholder="Enter your Address" required>
					</div>
					<div class="form-group">
						<i class="fas fa-lock"></i> <input type="password"
							name="userpassword" placeholder="Enter password" required>
					</div>

					<button type="submit" class="btn">Register Now</button>
				</form>

				<div class="login-link">
					<a href="userlog.jsp"> <i class="fas fa-sign-in-alt"></i>
						Already have an account? Sign in
					</a>
				</div>
			</div>
		</div>
	</div>
</body>
</html>