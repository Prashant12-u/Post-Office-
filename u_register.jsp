<%-- 
    Document   : u_register
    Created on : Jan 20, 2025, 3:46:55 PM
    Author     : LENOVO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

    <!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
       <title>User Registration - Post Office</title>
    <link rel="stylesheet" href="bootstrap.css">
    <style>
        body {
            background-color: #1abc9c ;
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
        .btn-register {
            background-color: #007bff;
            color: #ffffff;
        }
    </style>
    <script src="validation.js"></script>
</head>
<body>
    <div class="jumbotron">
        <form action="Uregisters" method="post"> 
            <h2>Registration</h2>

            <div class="form-group">
                <label>Full Name</label>
                <input type="text" class="form-control" onkeypress="javascript:return isString(event)" name="full_name" placeholder="Enter Full Name" required />
            </div>

            

            <div class="form-group">
                <label>Email</label>
                <input type="email" class="form-control" name="email" placeholder="Enter your email address" required />
            </div>

            <div class="form-group">
                <label>Contact</label>
                <input type="text" class="form-control" onkeypress="javascript:return isContactno(event)"title="Phone number with 7-9 and remaing 9 digit with 0-9" maxlength="10" pattern="[7-9]{1}[0-9]{9}" name="Contact" placeholder="Enter contact number" required />
            </div>

            <div class="form-group">
                <label>Address</label>
                <textarea class="form-control" name="address"  rows="3" placeholder="Enter your address" required></textarea>
            </div>

            <div class="form-group">
                
            </div>

            <div class="form-group">
                <label>Username</label>
                <input type="text" class="form-control" onkeypress="javascript:return isAlphanumric(event)" name="user_name" placeholder="Enter Username" required />
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" class="form-control"String passwordRegex = "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!])(?=\\S+$).{8,}$"
 name="password" placeholder="Enter your password" required />
            </div>
            
             <div class="form-group">
                 <label for="district" >Select District:</label>
                 <select id="district" onchange="populateTalukas()" name="dist" class="form-control">
        <option value="">--Select District--</option>
    </select>

   
        
        </div>
        
        <div class="form-group">
               <label for="taluka">Select City:</label>
               <select id="taluka" name="taluka" class="form-control">
        <option value="">--Select City--</option>
      </select>
               <br>
                <input type="submit" name="btn_register" value="register" class="btn btn-primary btn-lg btn-block" />
        </form>
    </div>
           <script>
        // Static Data: Districts and Talukas
        const districtData = {
             "Kolhapur":["Gadhingaj","Chandgad","Ajara","kagal"],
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
