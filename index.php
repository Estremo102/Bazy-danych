<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <form id="register" method="post" action="register.php">
        <input type="text" name="login" placeholder="Login" required><br>
        <input type="email" name="email" placeholder="Email" required><br>
        <input type="password" name="password" placeholder="Hasło" required><br>
        <input type="password" name="confirm_password" placeholder="Potwierdź hasło" required><br>
        <input type="text" name="first_name" placeholder="Imię" required><br>
        <input type="text" name="last_name" placeholder="Nazwisko" required><br>
        <button type="submit">Zarejestruj się</button>
    </form>
</body>
</html>