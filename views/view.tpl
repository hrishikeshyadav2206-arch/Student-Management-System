<html>
	<head>
		<title>View Record</title>
		<style>
			*{font-size:40px;text-align:center:margin:auto;}
			body{background-color:azure;}
			table{width:80%;}
		</style>
	</head>
	<body>
		<h1>Student Records </h1>
		<table border="5">
			<tr>
				<th>Roll No</th>
				<th>Name</th>
				<th>SPCC Marks</th>
				<th>CSS Marks</th>
				<th>AI Marks</th>
			</tr>
			
		%if msg:
			%for m in msg:
			<tr>
				<td>{{m[0]}}</td>
				<td>{{m[1]}}</td>
				<td>{{m[2]}}</td>
				<td>{{m[3]}}</td>
				<td>{{m[4]}}</td>
			</tr>
			%end
		%end
		</table>
	</body>	
</html>