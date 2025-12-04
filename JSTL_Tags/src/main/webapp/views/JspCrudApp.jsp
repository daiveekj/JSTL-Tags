
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee CRUD (JSTL + MySQL)</title>
<style>
body {
	font-family: Arial, sans-serif;
	margin: 2rem;
}

h2 {
	margin-bottom: .5rem;
}

.status {
	margin: 1rem 0;
	color: #0b7;
}

.error {
	margin: 1rem 0;
	color: #c00;
}

.grid {
	display: grid;
	grid-template-columns: 140px 1fr;
	gap: .5rem .75rem;
	align-items: center;
}

.row {
	display: flex;
	gap: .5rem;
	align-items: center;
	flex-wrap: wrap;
	margin-bottom: .5rem;
}

.label {
	font-weight: bold;
	min-width: 110px;
	display: inline-block;
}

input[type="text"] {
	padding: .25rem .4rem;
}

.btn {
	padding: .3rem .6rem;
	border: 1px solid #999;
	background: #fafafa;
	cursor: pointer;
}

.btn-danger {
	border-color: #c33;
	background: #ffecec;
	color: #a00;
}

.card {
	border: 1px solid #ddd;
	padding: 1rem;
	margin-bottom: 1rem;
	border-radius: 6px;
}

hr {
	border: none;
	border-top: 1px solid #eee;
	margin: .75rem 0;
}

small.help {
	color: #666;
}
</style>
<script>
	function confirmDelete(empId) {
		return confirm('Delete employee ID ' + empId + '?');
	}
</script>
</head>
<body>
	<h2>Employee CRUD</h2>

	<!-- DataSource -->
	<sql:setDataSource var="db" driver="com.mysql.cj.jdbc.Driver"
		url="jdbc:mysql://localhost:3306/mphasis?useSSL=false&serverTimezone=UTC"
		user="root" password="root@39" />

	<!-- ACTIONS -->
	<c:catch var="err">

		<!-- CREATE -->
		<c:if test="${param.action == 'create'}">
			<c:set var="pId" value="${fn:trim(param.employeeid)}" />
			<c:set var="pName" value="${fn:trim(param.name)}" />
			<c:set var="pDept" value="${fn:trim(param.department)}" />

			<c:choose>
				<c:when test="${not empty pId}">
					<sql:update dataSource="${db}" var="createRes">
                        INSERT INTO employee (employeeid, name, department) VALUES (?, ?, ?)
                        <sql:param value="${pId}" />
						<sql:param value="${pName}" />
						<sql:param value="${pDept}" />
					</sql:update>
				</c:when>
				<c:otherwise>
					<sql:update dataSource="${db}" var="createRes">
                        INSERT INTO employee (name, department) VALUES (?, ?)
                        <sql:param value="${pName}" />
						<sql:param value="${pDept}" />
					</sql:update>
				</c:otherwise>
			</c:choose>

			<div class="status">
				<c:choose>
					<c:when test="${createRes > 0}">
                        Created employee <strong><c:out
								value="${pName}" /></strong>.
                    </c:when>
					<c:otherwise>
                        No row inserted (check values or constraints).
                    </c:otherwise>
				</c:choose>
			</div>
		</c:if>

		<!-- UPDATE -->
		<c:if test="${param.action == 'update' && not empty param.employeeid}">
			<c:set var="uId" value="${fn:trim(param.employeeid)}" />
			<c:set var="uName" value="${fn:trim(param.name)}" />
			<c:set var="uDept" value="${fn:trim(param.department)}" />

			<sql:update dataSource="${db}" var="updateRes">
                UPDATE employee
                SET name = ?, department = ?
                WHERE employeeid = ?
                <sql:param value="${uName}" />
				<sql:param value="${uDept}" />
				<sql:param value="${uId}" />
			</sql:update>
			<div class="status">
				<c:choose>
					<c:when test="${updateRes > 0}">
                        Updated employee ID <strong><c:out
								value="${uId}" /></strong>.
                    </c:when>
					<c:otherwise>
                        No row updated (ID may not exist).
                    </c:otherwise>
				</c:choose>
			</div>
		</c:if>

		<!-- DELETE -->
		<c:if test="${param.action == 'delete' && not empty param.employeeid}">
			<sql:update dataSource="${db}" var="deleteRes">
                DELETE FROM employee WHERE employeeid = ?
                <sql:param value="${fn:trim(param.employeeid)}" />
			</sql:update>
			<div class="status">
				<c:choose>
					<c:when test="${deleteRes > 0}">
                        Deleted employee ID <strong><c:out
								value="${param.employeeid}" /></strong>.
                    </c:when>
					<c:otherwise>
                        No row deleted (ID may not exist or is referenced by other tables).
                    </c:otherwise>
				</c:choose>
			</div>
		</c:if>
	</c:catch>

	<!-- Show any caught errors -->
	<c:if test="${not empty err}">
		<div class="error">
			Error:
			<c:out value="${err}" />
		</div>
	</c:if>

	<!-- CREATE FORM -->
	<div class="card">
		<h3>Create new employee</h3>
		<form method="post" class="grid">
			<input type="hidden" name="action" value="create" /> <label
				class="label" for="employeeid">EmployeeId:</label> <input
				id="employeeid" type="text" name="employeeid"
				placeholder="leave blank if AUTO_INCREMENT" /> <label class="label"
				for="name">Name:</label> <input id="name" type="text" name="name"
				required /> <label class="label" for="department">Department:</label>
			<input id="department" type="text" name="department" required /> <span></span>
			<button type="submit" class="btn">Create</button>
		</form>
		<small class="help">If your table has AUTO_INCREMENT on
			employeeid, don’t enter it above.</small>
	</div>

	<!-- READ -->
	<sql:query dataSource="${db}" var="res">
        SELECT employeeid, name, department
        FROM employee
        ORDER BY employeeid;
    </sql:query>

	<c:if test="${empty res.rows}">
		<p>No rows found.</p>
	</c:if>

	<!-- UPDATE + DELETE per row -->
	<c:forEach var="row" items="${res.rows}">
		<div class="card">
			<!-- Update form -->
			<form method="post" class="row">
				<input type="hidden" name="action" value="update" /> <input
					type="hidden" name="employeeid" value="${row.employeeid}" /> <span
					class="label">EmployeeId:</span> <span><c:out
						value="${row.employeeid}" /></span> <span class="label">Name:</span> <input
					type="text" name="name" value="${row.name}" required /> <span
					class="label">Department:</span> <input type="text"
					name="department" value="${row.department}" required />

				<button type="submit" class="btn">Update</button>
			</form>

			<hr />

			<!-- Delete form -->
			<form method="post" class="row"
				onsubmit="return confirmDelete('${row.employeeid}')">
				<input type="hidden" name="action" value="delete" /> <input
					type="hidden" name="employeeid" value="${row.employeeid}" />
				<button type="submit" class="btn btn-danger">Delete</button>
			</form>
		</div>
	</c:forEach>

</body>
</html>
