<%-- 
    Document   : a_register
    Created on : Jan 23, 2025, 10:02:14 PM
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
    background-color: #40E0D0; /* Light gray background */
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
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
   
</head>
    <body>
       <script src="validation.js"></script>
      
       <div class="jumbotron">
     <form action="admin_register" method="POST">
        <h2>Admin Register</h2>
       
            
            <div class="form-group">
                <label>Full Name:</label>
                <input type="text" class="form-control"onkeypress="javascript:return isString(event)"  name="admin_name" placeholder="Enter full name" required/>
            </div>

            
            
            <div class="form-group">
                <label>Email:</label>
                <input type="email" class="form-control"  name="admin_email" placeholder="Enter email address" required/>
            </div>

            <div class="form-group">
                    <label>Address</label>
                    <textarea  name="address" class="form-control" placeholder="Enter address" rows="3" required></textarea>
                </div>
       
        <div class="form-group">
                <label>Contact</label>
                <input type="tel" class="form-control" pattern="[7-9]{1}[0-9]{9}" 
                                                             title="Phone number with 7-9 and remaing 9 digit with 0-9"onkeypress="javascript:return isContactno(event)" maxlength="10" pattern="[7-9]{1}[0-9]{9}" name="Contact" placeholder="Enter contact number" required />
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

        </div>
        
        
            <div class="form-group">
                    <label>Username</label>
                    <input type="text"  name="username" class="form-control"onkeypress="javascript:return isAlphanumric(event)" placeholder="Enter username" required/>
                </div>
        
        
            
            <div class="form-group">
                <label>Password:</label>
                <input type="password" class="form-control" String passwordRegex = "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!])(?=\\S+$).{8,}$"
                         name="admin_password" placeholder="Enter password" required/>
            </div>
        
        

           
            <input type="submit" name="btn_submit" value="Submit" class="btn btn-primary"/> 
            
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
