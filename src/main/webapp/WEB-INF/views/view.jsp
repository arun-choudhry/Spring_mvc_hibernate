<%@ page import="java.util.List" %>
<%@ page import="com.cdac.Student" %>

<!DOCTYPE html>
<html>

<head>
    <title>View Students</title>
</head>

<body>

    <h2>Registered Students</h2>

    <table border="1" cellpadding="10">

        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Course</th>
            <th>Gender</th>
        </tr>

        <%

            List<Student> students =
                (List<Student>) request.getAttribute("students");

            for(Student s : students) {

        %>

        <tr>

            <td><%= s.getSid() %></td>

            <td><%= s.getName() %></td>

            <td><%= s.getEmail() %></td>

            <td><%= s.getCourse() %></td>

            <td><%= s.getGender() %></td>

        </tr>

        <%

            }

        %>

    </table>

    <br>

    <a href="register">Register New Student</a>

</body>

</html>
