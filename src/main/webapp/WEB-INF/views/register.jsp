<!DOCTYPE html>
<html>
<head>
    <title>Student Registration</title>
</head>

<body>

    <h2>Student Registration</h2>

    <form action="saveStudent" method="post">

        Name:
        <input type="text" name="name" required>

        <br><br>

        Email:
        <input type="email" name="email" required>

        <br><br>

        Course:

        <select name="course">

            <option value="DBDA">DBDA</option>
            <option value="DITISS">DITISS</option>
            <option value="DAC">DAC</option>
            <option value="AI">AI</option>

        </select>

        <br><br>

        Gender:

        <input type="radio"
               name="gender"
               value="Male"> Male

        <input type="radio"
               name="gender"
               value="Female"> Female

        <br><br>

        <input type="submit" value="Register">

    </form>

    <br>

    <a href="viewStudents">View All Students</a>

</body>
</html>
