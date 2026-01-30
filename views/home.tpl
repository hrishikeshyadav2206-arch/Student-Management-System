<html>
<head>
	<title>Home Page</title>
	<style>
		body {
			background-color: azure;
			text-align: center;
			font-family: Arial, sans-serif;
		}
		h1 {
			font-size: 40px;
			margin-top: 50px;
		}
		.button {
			display: inline-block;
			padding: 15px 30px;
			margin: 20px;
			font-size: 24px;
			background-color: #4CAF50;
			color: white;
			text-decoration: none;
			border-radius: 10px;
			transition: background-color 0.3s;
		}
		.button:hover {
			background-color: #45a049;
		}
	</style>
</head>
<body>
	<h1>Student Management System</h1>
	
	<a href="/add" class="button">Add New Record</a>
	<a href="/view" class="button">View Records</a>
	<a href="/update" class="button">Update Record</a>
	<a href="/delete" class="button">Delete Record</a>

</body>
</html>
