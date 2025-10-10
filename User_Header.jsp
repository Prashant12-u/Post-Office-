<%-- 
    Document   : User_Header
    Created on : Feb 16, 2025, 5:05:17 PM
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
        /* General page styling for user side */
body {
    font-family: 'Arial', sans-serif;
    margin: 0;
    padding: 0;
    background-color: #f8f9fa;
}

/* Navbar Styling */
.navbar {
    background-color: #007bff !important;
    padding: 10px 15px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.navbar-brand {
    font-size: 20px;
    font-weight: bold;
    color: #ffffff !important;
}

/* Navbar Links */
.navbar-nav .nav-link {
    color: #ffffff !important;
    padding: 10px 15px;
    font-size: 14px;
    transition: all 0.3s ease;
    border-radius: 5px;
}

.navbar-nav .nav-link:hover {
    background-color: #0056b3;
    color: #ffffff !important;
}

/* Active Link */
.navbar-nav .nav-item.active .nav-link {
    background-color: #0056b3;
    font-weight: bold;
    color: #ffffff !important;
    border-radius: 5px;
}

/* Navbar Toggler */
.navbar-toggler {
    border: none;
}

body {
     background-image:url('imges/post.jpg');
    background-size: cover; 
    background-repeat: no-repeat; 
    background-position: center center; 
    background-attachment: fixed; 
    height: 100vh; 
    margin: 0;
    padding: 0; 
}


/* Optional: Padding for content below navbar */
.container {
    margin-top: 20px;
}




        </style>
    </head>
    <body>
       <nav class="navbar navbar-expand-lg navbar-light bg-light">
  <a class="navbar-brand" href="User_Header.jsp">Post Office</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>
  <div class="collapse navbar-collapse" id="navbarNav">
    <ul class="navbar-nav">
      <li class="nav-item active">
          <a class="nav-link" href="u_addcourier.jsp">Add Currier  <span class="sr-only">(current)</span></a>
      </li>
      <li class="nav-item">
          <a class="nav-link" href="u_complaint.jsp">Complaints</a>
      </li>
      <li class="nav-item">
          <a class="nav-link" href="u_feedback.jsp">Feedback</a>
      </li>
        <li class="nav-item">
            <a class="nav-link" href="User_MyCurrier.jsp">My Currier</a>
      </li>
      
        <li class="nav-item">
           <a class="nav-link" href="u_feedback_list.jsp">Feedback List</a>
      </li>
      
       <li class="nav-item">
           <a class="nav-link" href="u_complaint_list.jsp">Complaint List</a>
      </li>
      
        <li class="nav-item">
            <a class="nav-link" href="index.html">Logout</a>
      </li>
     
    </ul>
  </div>
</nav>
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
