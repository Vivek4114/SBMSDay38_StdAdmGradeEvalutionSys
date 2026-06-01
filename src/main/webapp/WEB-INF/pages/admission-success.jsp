<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Result</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: linear-gradient(to right, #43cea2, #185a9d);
	margin: 0;
	padding: 0;
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
}

.container {
	background: #fff;
	padding: 30px;
	border-radius: 12px;
	width: 500px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.2);
	text-align: center;
}

h2 {
	margin-bottom: 20px;
	color: #333;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 10px;
}

th {
	background: #185a9d;
	color: white;
	padding: 10px;
}

td {
	padding: 10px;
	border-bottom: 1px solid #ddd;
}

tr:nth-child(even) {
	background-color: #f2f2f2;
}

tr:hover {
	background-color: #e6f2ff;
}

.grade {
	font-weight: bold;
	color: #2c7be5;
}

.btn {
	display: inline-block;
	margin-top: 20px;
	padding: 10px 15px;
	background: #43cea2;
	color: white;
	text-decoration: none;
	border-radius: 5px;
	transition: 0.3s;
}

.btn:hover {
	background: #2bbd8a;
}
</style>

</head>
<body>

	<div class="container">
		<h2>Student Result</h2>

		<table>
			<thead>
				<tr>
					<th>Name</th>
					<th>Roll No</th>
					<th>Total</th>
					<th>Percentage</th>
					<th>Grade</th>
				</tr>
			</thead>

			<tbody>
				<tr>
					<td><c:out value="${std.name}" /></td>
					<td><c:out value="${std.rollNo}" /></td>
					<td><c:out value="${total}" /></td>
					<td><c:out value="${percentage}" />%</td>
					<td class="grade"><c:out value="${grade}" /></td>
				</tr>
			</tbody>
		</table>

		<!-- ✅ Conditional Messages using c:if -->
		<c:if test="${grade == 'A'}">
			<p style="color: green;">Excellent Performance 🎉</p>
		</c:if>

		<c:if test="${grade == 'B'}">
			<p style="color: blue;">Good Job 👍</p>
		</c:if>

		<c:if test="${grade == 'C'}">
			<p style="color: orange;">Average Performance ⚠️</p>
		</c:if>

		<c:if test="${grade == 'Fail'}">
			<p style="color: red;">You Need Improvement ❌</p>
		</c:if>

		<a href="./" class="btn">Go Back</a>
	</div>

</body>
</html>