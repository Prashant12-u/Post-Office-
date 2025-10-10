<%-- 
    Document   : a_login
    Created on : Jan 23, 2025, 10:09:25 PM
    Author     : LENOVO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="bootstrap.css">
    <style>
       body {
    background-image: url('imges/newpost.jpg');
    background-size: cover; 
    background-repeat: no-repeat; 
    background-position: center center; 
    background-attachment: fixed; 
    height: 100vh; 
    margin: 0; 
    padding: 10px;
}

        
        .jumbotron {
            max-width: 400px;
            margin: 100px auto;
            background: #EBEBEB;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        .jumbotron h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .btn-login {
            background-color: #007bff;
            color: #ffffff;
        }
    </style>
</head>
<body>
    <script src="validation.js"></script>
         <div class="jumbotron">
    
        <h2>Admin Login</h2>
        <form action="Admin_Header.jsp" method="POST">
           
            
            <div class="form-group">
                <label>Username:</label>
                <input type="text" class="form-control" onkeypress="javascript:return isAlphanumric(event)" name="username" placeholder="Enter username" required>
            </div>
            
            
            <div class="form-group">
                <label>Password:</label>
                <input type="password" class="form-control" String passwordRegex = "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!])(?=\\S+$).{8,}$"
                     name="password" placeholder="Enter password" required>
            </div>
            
             <input type="submit" name="btn_submit" value="Submit" class="btn btn-primary"/> 
             
             <p class="text-center mt-3">
                    <a href="forgot_password.jsp" onclick="showResetForm()">Forgot Password?</a>
                </p>
            
                <div class="register-link">
              <p>Don't have an account? <a href="a_register.jsp">Register here</a></p>
               </div>

        </form>
    </div>
</div>
</body>
</html>