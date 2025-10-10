<%-- 
    Document   : u_feedback
    Created on : Jan 23, 2025, 8:29:00 PM
    Author     : LENOVO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <style>
       body {
    background-color: #40E0D0;   
    background-size: cover; 
    background-repeat: no-repeat; 
    background-position: center center; 
    background-attachment: fixed; 
    height: 100vh; 
    margin: 0;
    padding: 0; 
}


        
        .jumbotron {
            max-width: 600px;
            margin: 50px auto;
            background: #ffffff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        .jumbotron h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .btn-submit {
            background-color: #007bff;
            color: #ffffff;
        }
    </style>

        
        
    </head>
    <body>
        <%@include file="User_Header.jsp" %>
        <script src="validation.js"></script>
         <div class="jumbotron">
        
            <h2>User Feedback</h2>
            <form action="submit_feedback" method="POST">
                <div class="form-group">
                    <label>Full Name:</label>
                    <input type="text"  name="u_name" class="form-control"onkeypress="javascript:return isString(event)" placeholder="Enter your full name" required/>
                </div>
                <div class="form-group">
                    <label>Email Address:</label>
                    <input type="email"  name="u_email" class="form-control" placeholder="Enter your email address" required/>
                </div>
                
                <div class="form-group">
                <label>Contact</label>
                <input type="tel" class="form-control"  pattern="[7-9]{1}[0-9]{9}" 
                                                             title="Phone number with 7-9 and remaing 9 digit with 0-9" onkeypress="javascript:return isContactno(event)" maxlength="10" pattern="[7-9]{1}[0-9]{9}" name="Contact" placeholder="Enter Username" required />
            </div>
                
                <div class="form-group">
                    <label>Your Feedback:</label>
                    <textarea  name="u_feedback" rows="4" class="form-control" onkeypress="javascript:return isString(event)" placeholder="Write your feedback here..." required></textarea>
                </div>
                  <input type="submit" name="btn_submit" value="Submit Feedback" class="btn btn-primary"/>
            </form>
        
    </div>
    </body>
</html>
