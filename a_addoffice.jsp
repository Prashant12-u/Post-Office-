<%-- 
    Document   : a_addoffice
    Created on : Jan 23, 2025, 10:23:22 PM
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
  background-color: #40E0D0 ;     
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
            background: #EBEBEB;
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
           <%@include file="Admin_Header.jsp" %>
            <script src="validation.js"></script>
        <div class="jumbotron">
        
            <h2>Add Office</h2>
            <form action="add_office" method="POST">
                <div class="form-group">
                    <label>Office Name:</label>
                    <input type="text"  name="name" class="form-control"onkeypress="javascript:return isString(event)"  placeholder="Enter Name" required>
                </div>
                
                <div class="form-group">
                <label>Address</label>
                <textarea class="form-control" name="address" onkeypress="javascript:return isAlphanumric(event)" rows="3" placeholder="Enter your address" required></textarea>
            </div>
                
                <div class="form-group">
                 <label for="district" >Select District:</label>
                 <select id="district" onchange="populateTalukas()" name="district" class="form-control">
        <option value="">--Select District--</option>
    </select>

   
        
        </div>
        
        <div class="form-group">
               <label for="taluka">Select City:</label>
               <select id="taluka" name="taluka" class="form-control">
        <option value="">--Select City--</option>
    </select>
                
                <div class="form-group">
                    <label >Location:</label>
                    <textarea  name="location" class="form-control" rows="3" onkeypress="javascript:return isString(event)" placeholder="Enter Office Location" required></textarea>
                </div>
                <div class="form-group">
                    <label>Contact Number:</label>
                    <input type="tel"  name="contact_number" pattern="[7-9]{1}[0-9]{9}" 
                                                             title="Phone number with 7-9 and remaing 9 digit with 0-9" class="form-control"onkeypress="javascript:return isnumber(event)" maxlength="10" pattern="[7-9]{1}[0-9]{9}" placeholder="Enter Contact Number" required>
                </div>
                <div class="form-group">
                    <label>Email:</label>
                    <input type="email" name="Email" class="form-control" placeholder="Enter email" required>
                </div>
                <input type="submit" name="btn_submit" value="Add Office" class="btn btn-primary"/>
            </form>
        </div>
               
    </body>
</html>
