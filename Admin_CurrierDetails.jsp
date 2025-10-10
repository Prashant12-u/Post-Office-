<%-- 
    Document   : Admin_CurrierDetails
    Created on : Feb 16, 2025, 8:38:30 PM
    Author     : LENOVO
--%>


<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="bootstrap.css"/>
        <style>  
            
            body {
            background-color: #f8f9fa;
            margin: 20px;
            font-family: Arial, sans-serif;
        }
        .container {
            background-color: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        table {
            width: 100%;
            background-color: #fff;
            border-collapse: collapse;
            overflow: hidden;
            border-radius: 8px;
        }
        table th {
            background-color: #343a40;
            color: white;
            padding: 10px;
            text-align: center;
            font-weight: bold;
        }
        table td {
            padding: 10px;
            text-align: center;
            background-color: #fdfdfd;
            vertical-align: middle !important;
        }
        tr:nth-child(even) {
            background-color: #f8f9fa;
        }
        .form-control {
            padding: 5px;
            height: 34px;
            font-size: 14px;
            width: 100%;
        }
        .btn {
            padding: 5px 12px;
            font-size: 14px;
            background-color: #007bff;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 4px;
        }
        .btn:hover {
            background-color: #0056b3;
        }
        select {
            width: 100%;
            padding: 5px;
        }
        h3 {
            margin-bottom: 20px;
            color: #333;
        }
        .action-btns {
            display: flex;
            gap: 5px;
            justify-content: center;
        }
    </style> </style>

    </head>
    <body>
       <%@include file="Admin_Header.jsp" %>
       <table class="table table-bordered">
  <thead>
    <tr>
      <th scope="col">courier_id</th>
      <th scope="col">sender_name</th>
      <th scope="col">sender_address</th>
      <th scope="col">sender_contact</th>
      <th scope="col">receiver_name</th>
      <th scope="col">recerive_address</th>
       <th scope="col">recerive_contact</th>
        <th scope="col">parcel_weight</th>
          <th scope="col">District</th>
            <th scope="col">City</th>
       <th scope="col">Employee</th>
    </tr>
  </thead>
  <tbody>
       <% 
      Connection cn=null;
      Statement st=null;
     
       try
        {
            Class.forName("com.mysql.jdbc.Driver");
            cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/post","root","root");
            st = cn.createStatement();
            String sql ="Select * from add_courier";
            ResultSet result = st.executeQuery(sql);
            while(result.next()){
            
            %>
            <tr>
              <td><%=result.getString("courier_id")%></td>
                <td><%=result.getString("sender_name")%></td> 
                <td><%=result.getString("sender_address")%></td> 
                <td> <%=result.getString("sender_contact")%></td>    
                 <td><%=result.getString("receiver_name")%></td>
                 <td><%=result.getString("recerive_address")%></td> 
               <td><%=result.getString("recerive_contact")%></td> 
               <td><%=result.getString("parcel_weight")%></td>
                  <td><%=result.getString("dist")%></td>
                     <td><%=result.getString("city")%></td>
               
               <td><%=result.getString("employee")%></td>
            </tr>
            
            
            
            
            <%
            }
            
        }  
        catch(Exception ex)
        {
                   
         }

      
      %>
    
   
  </tbody>
</table>
    </body>
</html>