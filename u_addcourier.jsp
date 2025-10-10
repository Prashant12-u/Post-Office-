<%-- 
    Document   : u_addcourier
    Created on : Jan 23, 2025, 4:28:02 PM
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
        .add-courier-form h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .btn-submit {
            background-color: #007bff;
            color: #ffffff;
        }
    </style>
    
    <script>
        function cal()
        {
            
            var a=document.getElementById("w").value;
           document.getElementById("total").value=50*parseFloat(a);
        }
    </script>
    </head>
    <body>
        <%@include file="User_Header.jsp" %>
        <script src="validation.js"></script>
        <div class="jumbotron">
       <form action="u_addcourier" method="post">
         
        <h2>Add Courier</h2>            

       
                <div class="form-group">
                <label>Sender Name:</label>
                <input type="text" class="form-control" onkeypress="javascript:return isString(event)" name="sender_name" placeholder="Enter sender's name" required/>
            </div>
            
            <div class="form-group">
                <label>Sender Address:</label>
                 <textarea class="form-control"  name="Sender_address" rows="3" onkeypress="javascript:return isAlpanubric(event)" placeholder="Enter sender address" required></textarea>
            </div>
            
            <div class="form-group">
                <label>Sender Contact:</label>
                <input type="tel" class="form-control"onkeypress="javascript:return isContactno(event)" maxlength="10" pattern="[7-9]{1}[0-9]{9}" 
                                                             title="Phone number with 7-9 and remaing 9 digit with 0-9"  name="sender_contact" placeholder="Enter sender's contact" required/>
            </div>
            
           
            <div class="form-group">
                <label>Receiver Name:</label>
                <input type="text" class="form-control" onkeypress="javascript:return isString(event)" name="receiver_name" placeholder="Enter receiver's name" required/>
            </div>
            <div class="form-group">
                <label>Receiver Address:</label>
                <textarea class="form-control"  name="receiver_address" rows="3" onkeypress="javascript:return isAlpanubric(event)" placeholder="Enter receiver's address" required></textarea>
            </div>

            <div class="form-group">
                <label>Receiver Contact:</label>
                <input type="tel" class="form-control"pattern="[7-9]{1}[0-9]{9}" onkeypress="javascript:return isContactno(event)"maxlength="10"
                                                             title="Phone number with 7-9 and remaing 9 digit with 0-9"  name="receiver_contact" placeholder="Enter Receiver's contact" required/></textarea>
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
         <div>
             <label>Pin Code</label><br>
              <input type="text" name="pin" maxlength="6">
        </div>
            <div class="form-group">
                <label>Parcel Weight (kg):</label>
                <input type="text" class="form-control" onkeyup="cal()" id="w" onkeypress="javascript:return isFloat(event)" name="parcel_weight" placeholder="Enter parcel weight" required/>
            </div>
        
           <div class="form-group">
                <label>Total amount</label>
                <input type="number" class="form-control" onkeyup="cal()" id="total" onkeypress="javascript:return isFloat(event)" name="Amount" placeholder="amount" required/>
            </div>
        
            <input type="submit" name="btn_submit" value="Add Courier" class="btn btn-primary"/>

        </div>
          </form>   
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
            
            

            
             
       
    </div>

    </body>
</html>
