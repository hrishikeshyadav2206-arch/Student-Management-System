<html>
	<head>
		<title>Add New Record</title>
		<style>
			*{font-size:40px;text-align:center;margin:auto;}
			body{background-color:azure;}
		</style>
	</head>
	<body>
		<h1>Add New Student Record</h1>
		<a	href="/"	>Home</a>
	
		<form method="POST">
			<label>Enter Roll No :-</label>
			<input type="number"		name="rno"	required/>
			<br/><br/>
			<label>Enter Name :-</label>
			<input type="text"	name="name"	required/>
			<br/><br/>
			<label>Enter Marks In SPCC :-</label>
			<input type="number"		name="m1">				<br/><br/>
			<label>Enter Marks In CSS :-</label>
			<input type="number"		name="m2">				<br/><br/>
			<label>Enter Marks In AI :-</label>
			<input type="number"		name="m3">				<br/><br/>
			<input type="Submit"		/>	
		</form>
		%if msg:
			<h2>{{msg}}</h2>
		%end
	</body>
</html>