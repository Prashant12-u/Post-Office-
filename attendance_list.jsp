<%-- 
    Document   : attendance_list
    Created on : Feb 10, 2025, 10:16:10 AM
    Author     : LENOVO
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Attendance Management</title>
    <link rel="stylesheet" href="bootstrap.css"/> 
   <style>
        /* General Page Styling */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #b3b6b7;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 90%;
            max-width: 1200px;
            margin: 30px auto;
            background: #ffffff;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            border-radius: 12px;
            overflow: hidden;
        }

        .header {
            background-color: #007bff;
            color: #ffffff;
            padding: 15px;
            font-size: 24px;
            font-weight: bold;
            text-align: center;
            border-bottom: 5px solid #0056b3;
        }

        /* Table Styling */
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
        }

        table th {
            background-color: #007bff;
            color: #ffffff;
            padding: 12px;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
            text-align: center;
        }

        table td {
            padding: 10px;
            text-align: center;
            color: #555;
            border-bottom: 1px solid #f0f0f0;
        }

        /* Alternate Rows */
        tbody tr:nth-child(odd) {
            background-color: #f9f9f9;
        }

        tbody tr:hover {
            background-color: #f1f1f1;
            transition: background 0.3s ease;
        }

        /* Responsive Table */
        @media (max-width: 768px) {
            table, thead, tbody, th, td, tr {
                display: block;
            }

            thead tr {
                display: none;
            }

            tr {
                margin-bottom: 15px;
                border: 1px solid #ddd;
                border-radius: 8px;
                overflow: hidden;
                background: #fff;
            }

            td {
                text-align: right;
                padding-left: 50%;
                position: relative;
            }

            td::before {
                content: attr(data-label);
                position: absolute;
                left: 10px;
                width: calc(50% - 10px);
                font-weight: bold;
                text-align: left;
            }
        }

    </style>
</head>
<body>
    <%@include file="Admin_Header.jsp" %>
    <div class="container">
        <h3 class="mb-4">Employee Attendance Management</h3>
        <div class="table-responsive">
            <table class="table table-bordered table-striped table-hover">
                <thead class="thead-dark">
                    <tr>
                        <th scope="col">Attendance ID</th>
                        <th scope="col">Employee ID</th>
                        <th scope="col">Employee Name</th>
                        <th scope="col">Date</th>
                        <th scope="col">Status</th>
                        <th scope="col">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        Connection cn = null;
                        Statement st = null;

                        try {
                            Class.forName("com.mysql.jdbc.Driver");
                            cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/post", "root", "root");
                            st = cn.createStatement();
                            String sql = "SELECT * FROM attendance";
                            ResultSet result = st.executeQuery(sql);
                            while (result.next()) {
                    %>
                    <tr>
                        <form action="a_attendance" method="POST">
                            <td><input type="text" name="txt_id" class="form-control form-control-sm" value="<%=result.getString("attendance_id")%>" readonly/></td>
                            <td><input type="text" class="form-control form-control-sm" value="<%=result.getString("employee_id")%>" name="employee_id" required/></td>
                            <td><textarea class="form-control form-control-sm" name="employee_name" required><%=result.getString("employee_name")%></textarea></td>
                            <td><input type="date" class="form-control form-control-sm" value="<%=result.getString("e_Date")%>" name="attendance_date" required/></td>
                            <td><input type="text" class="form-control form-control-sm" value="<%=result.getString("Emp_status")%>" name="attendance_status" required/></td>
                            <td>
                                <input type="submit" name="btn_submit" value="Update" class="btn btn-success btn-sm"/>
                                <input type="submit" name="btn_submit" value="Delete" class="btn btn-danger btn-sm"/>
                            </td>
                        </form>
            
            
            
            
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
