<html>
<head>
	<title>Update Student</title>
	<style>
		body {
			text-align: center;
			font-size: 25px;
			background-color: lavender;
			font-family: Arial, sans-serif;
		}
		.button {
			margin-top: 15px;
			padding: 10px 20px;
			font-size: 20px;
			background-color: #4CAF50;
			color: white;
			border: none;
			border-radius: 8px;
			text-decoration: none;
			cursor: pointer;
		}
	</style>
</head>
<body>
	<h2>Update Student Record</h2>

	
	<form method="POST">
		<label>Enter Roll No:</label>
		<input type="number" name="rno" required />
		<input type="submit" name="search" value="Search" class="button" />
	</form>

	% if student:
		<form method="POST">
			<input type="hidden" name="rno" value="{{student[0]}}" />
			<br/><br/>
			<label>Name:</label>
			<input type="text" name="name" value="{{student[1]}}" required /><br/><br/>
			<label>Marks1:</label>
			<input type="number" name="m1" value="{{student[2]}}" required /><br/><br/>
			<label>Marks2:</label>
			<input type="number" name="m2" value="{{student[3]}}" required /><br/><br/>
			<label>Marks3:</label>
			<input type="number" name="m3" value="{{student[4]}}" required /><br/><br/>
			<input type="submit" name="update" value="Update" class="button" />
		</form>
	% end

	<br/>
	<a href="/" class="button">Back to Home</a>

	% if msg:
		<h3>{{msg}}</h3>
	% end
</body>
</html>
