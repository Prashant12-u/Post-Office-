<%-- 
    Document   : a_addemployee
    Created on : Jan 23, 2025, 10:18:56 PM
    Author     : LENOVO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Employee</title>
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

        /* ===== Form Container Styling ===== */
        .jumbotron {
            max-width: 600px;
            margin: 50px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
            border-left: 6px solid #007bff;
            transition: all 0.3s ease-in-out;
        }

        /* Hover effect for better UI */
        .jumbotron:hover {
            transform: scale(1.02);
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.2);
        }

        /* Header Styling */
        .jumbotron h2 {
            text-align: center;
            margin-bottom: 20px;
            font-weight: bold;
            color: #333;
            text-transform: uppercase;
        }

        /* ===== Form Elements Styling ===== */
        .form-group label {
            font-weight: bold;
            color: #555;
        }

        .form-control {
            border-radius: 6px;
            border: 1px solid #ccc;
            padding: 10px;
            font-size: 16px;
        }

        .form-control:focus {
            border-color: #007bff;
            box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
        }

        /* ===== Button Styling ===== */
        .btn-submit {
            background-color: #007bff;
            color: #ffffff;
            padding: 12px;
            font-size: 18px;
            border-radius: 6px;
            border: none;
            width: 100%;
            transition: all 0.3s ease;
        }

        .btn-submit:hover {
            background-color: #0056b3;
            cursor: pointer;
        }
        </style>
    </head>
    
    <body>
        <%@include file="Admin_Header.jsp" %>
        <script src="validation.js"></script>
        

        <div class="jumbotron">
            <h2>Add Employee</h2>
            <form action="add_emp" method="POST">
                
                <div class="form-group">
                    <label>Full Name:</label>
                    <input type="text" name="full_name" onkeypress="javascript:return isString(event)"  
                        class="form-control" placeholder="Enter Full Name" required>
                </div>

                <div class="form-group">
                    <label>Email:</label>
                    <input type="email" name="email" class="form-control" placeholder="Enter Email" required>
                </div>

                 <div class="form-group">
                    <label> Employee Password:</label>
                    <input type="password" name="emp_password" class="form-control" placeholder="Enter Password" required>
                </div>
                <div class="form-group">
                    <label>Contact:</label>
                    <input type="tel" name="contact" onkeypress="javascript:return isContactno(event)" 
                        maxlength="10" pattern="[7-9]{1}[0-9]{9}" class="form-control" placeholder="Enter Phone Number" required>
                </div>

                <div class="form-group">
                    <label>Address:</label>
                    <textarea name="address" class="form-control" 
                        rows="3" placeholder="Enter Address" required></textarea>
                </div>

                 <label>District</label>
                <select name="district" id="district" class="form-control" required onchange="populateTalukas()">
                    <option value="">--Select District--</option>
                </select>

                <label>City</label>
                <select name="taluka" id="taluka" class="form-control" required>
                    <option value="">--Select City--</option>
                </select>
                
                <div class="form-group">
                    <label>Position</label>
                    <select class="form-control" name="position" required>
                        <option>-- Select Position --</option>
                        <option>Clerk</option>
                        <option>Mail Carrier</option>
                        <option>Postmaster</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Joining Date:</label>
                    <input type="date" id="joiningDate"  name="joining_date" class="form-control" required>
                </div>

                <div class="form-group">
                    <label>Salary (₹):</label>
                    <input type="number" name="salary" onkeypress="javascript:return isnumber(event)" max="50000"
                        class="form-control" placeholder="Enter Salary" required>
                </div>

                <div class="form-group">
                    <label>Office Id:</label>
                    <input type="number" name="office_id" onkeypress="javascript:return isnumber(event)" 
                        class="form-control" placeholder="Enter Office Id" required>
                </div>

                <input type="submit" name="btn_submit" value="Add Employee" class="btn btn-submit">
            </form>
        </div>
        <script>
        // Static Data: Districts and Talukas
        const districtData = {
            
            "Mumbai": ["Mumbai City", "Andheri", "Borivali", "Dadar"],
            "Pune": ["Pune", "Pimpri-Chinchwad", "Hadapsar", "Kothrud"],
            "Nagpur": ["Nagpur", "Kamptee", "Hingna", "Umred"],
            "Nashik":["Nashik","Igatpuri","Sinnar","Trimbak"]
        };

        // Populate the district dropdown
        function populateDistricts() {
            const districtSelect = document.getElementById("district");
            for (let district in districtData) {
                let option = document.createElement("option");
                option.value = district;
                option.textContent = district;
                districtSelect.appendChild(option);
            }
        }

        // Populate the taluka dropdown based on selected district
        function populateTalukas() {
            const talukaSelect = document.getElementById("taluka");
            const selectedDistrict = document.getElementById("district").value;

            // Clear existing options
            talukaSelect.innerHTML = '<option value="">--Select City--</option>';

            if (selectedDistrict) {
                districtData[selectedDistrict].forEach(taluka => {
                    let option = document.createElement("option");
                    option.value = taluka;
                    option.textContent = taluka;
                    talukaSelect.appendChild(option);
                });
            }
        }

        // Initialize districts on page load
        window.onload = populateDistricts;
    </script>
    </body>
</html>
