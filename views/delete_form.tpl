<!DOCTYPE html>
<html>
<head>
	<title>Delete Record</title>
	<style>
		body {
			text-align: center;
			font-size: 25px;
			background-color: azure;
			font-family: Arial, sans-serif;
		}
		form {
			margin-top: 50px;
		}
		.button {
			display: inline-block;
			margin-top: 20px;
			padding: 10px 20px;
			font-size: 20px;
			background-color: #4CAF50;
			color: white;
			border: none;
			border-radius: 8px;
			text-decoration: none;
			cursor: pointer;
		}
		.button:hover {
			background-color: #45a049;
		}
	</style>
</head>
<body>
	<h2>Delete Student Record</h2>

	<form method="POST">
		<label>Enter Roll Number:</label>
		<input type="number" name="rno" required />
		<br/><br/>
		<input type="submit" value="Delete" class="button" />
	</form>

	<br/>
	<a href="/" class="button">Back to Home</a>

	% if msg:
		<h3>{{msg}}</h3>
	% end
</body>
</html>
