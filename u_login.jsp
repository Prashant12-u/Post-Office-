<%-- 
    Document   : u_login
    Created on : Jan 23, 2025, 12:36:31 PM
    Author     : LENOVO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <style type="text/css">
            body {
    background-image: url('imges/newpost1.jpg');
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
            margin: 50px auto;
            padding: 20px;
            background:#EBEBEB;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        .btn-submit {
            background-color: #007bff;
            color: #ffffff;
        }
        </style>
    </head>
    <body>
         <script src="validation.js"></script>
            
            
        </div>
        <div class="jumbotron">
            <h3 class="text-center">User Login</h3>
            <form action="User_Login" method="POST">
                <div class="mb-3">
                    <label>Username</label>
                    <input type="text" class="form-control" id="username" onkeypress="javascript:return isAlphanumric(event)" name="username" placeholder="Enter your username" required/>
                </div>
                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" class="form-control" String passwordRegex = "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!])(?=\\S+$).{8,}$"
                                 name="password" placeholder="Enter your password" required/>
                </div>
                <button type="submit" class="btn btn-submit w-100" value="Submit">Submit</button>
                
<!--                 <p class="text-center mt-3">
                    <a href="u_forgot_password.jsp" onclick="showResetForm()">Forgot Password?</a>
                </p>-->
<br><br>
                <div class="register-link">
              <p>Don't have an account? <a href="u_register.jsp">Register here</a></p>
               </div>
                
            </form>
        </div>
    </div>
    </body>
</html>
