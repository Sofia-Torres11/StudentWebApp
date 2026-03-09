<%@page import="java.time.LocalDate"%>
<%@page import="java.time.Period"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<html>
<body>

<jsp:useBean id="student" class="org.mypackage.student.StudentBean" scope="session"/>

<jsp:setProperty name="student" property="name"/>
<jsp:setProperty name="student" property="birthdate"/>

<%
String birth = student.getBirthdate();

LocalDate birthDate = LocalDate.parse(birth);
LocalDate now = LocalDate.now();

int age = Period.between(birthDate, now).getYears();

int hour = java.time.LocalTime.now().getHour();

request.setAttribute("age", age);
request.setAttribute("hour", hour);
%>

<h1>
Hola <jsp:getProperty name="student" property="name"/>
</h1>

Edad: ${age}

<br><br>

<c:choose>

<c:when test="${hour < 12}">
Buenos días estudiante
</c:when>

<c:when test="${hour >= 12 && hour < 18}">
Buenas tardes estudiante
</c:when>

<c:otherwise>
Buenas noches estudiante
</c:otherwise>

</c:choose>

</body>
</html>