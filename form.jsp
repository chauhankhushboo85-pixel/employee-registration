<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>form page</title>
<style>
    body {
        background-color: pink;
        margin: 10;
       
    }
    .container {
    
    max-width: 550px;
    margin: 30px auto;
    
    background-color: white;
    border-radius: 15px;
    overflow: hidden;
}
.ab{
text-align:center;
}
h1{
text-align:center;
}
 table {
        width: 80%;
        margin: 30px auto;
        border-collapse: collapse;
    }

    th, td {
        border: 1px solid black;
        padding: 10px;
        text-align: center;
    }

    th {
        background-color: white;
    }

    td {
        background-color: white;
    }
.vf{
text-align:center;
cursor: pointer;
}
</style>
</head>
<body>
  <a href="logout">Logout</a>
<h1>REGISTRATION FORM</h1>
<div class="container">
<form id="employeeForm" action="${pageContext.request.contextPath}/addEmployee" method="post" >
      <div class="ab">
      <label>Identity no.:</label>
         <input type="text" 
           name="identity" id="identity"
           pattern="[A-Za-z0-9]+"
           title="Only letters and numbers are allowed"
           required>
        <br><br>
        
        <label>First name:</label>
        <input type="text"
       id="firstname"
       name="firstname"
       required>
        <br><br>
        
      <label>Middle name:</label>
       <input type="text"
       id="middlename"
       name="middlename">
        <br><br>
        
        <label>Last name:</label>
       <input type="text"
       id="lastname"
       name="lastname"
       required>
        <br><br>
        
        <label for="category">Designation:</label>
    <select id="designation" name="designation">
       <option value="">-- Select designation --</option>
        <option value="a">a</option>
        <option value="b">b</option>
        <option value="c">c</option>
        <option value="d">d</option>
    </select>
    <br><br>
    
        <label>Gender:</label>
         <input type="radio" id="male" name="gender" value="Male">
         <label for="male">Male</label>
         <input type="radio" id="female" name="gender" value="Female">
          <label for="female">Female</label>
          <input type="radio" id="other" name="gender" value="Other">
           <label for="other">Other</label>
           <br><br>
           
       <label for="dob">Date of Birth:</label>
            <input type="date" id="dob" name="dob" required>
            <br><br>
            
        <label>Mobile no:</label>
        <input type="tel" id="mobile" name="mobile" required>
        <br><br>
        
         <label>Email-id:</label>
        <input type="email" id="email" name="email" required>
        <br><br>
        
        <label for="directorate">Select Directorate:</label>
       <select id="directorate" name="directorate">
          <option value="">-- Select directorate --</option>
          <option value="1">1</option>
          <option value="2">2</option>
          <option value="3">3</option>
          <option value="4">4</option>
       </select>
       <br><br>
       
     <label>
    <input type="checkbox" id="regionCheck" onchange="enableTextBox()">
    region:
</label>
<input type="text" id="region" placeholder="region" name="region" disabled>
<script>
function enableTextBox() {
    let checkbox = document.getElementById("regionCheck");
    let textbox = document.getElementById("region");

    textbox.disabled = !checkbox.checked;
}
</script>
<br><br>
  
    <label>Type of Employment:</label><br>
    <input type="radio"
           id="government"
           name="employment"
           value="Government"
           onchange="calculateValidity()">
    <label for="government">Government</label>
    <input type="radio"
           id="contractual"
           name="employment"
           value="Contractual"
           onchange="calculateValidity()">
    <label for="contractual">Contractual</label>
    <br><br>
    <label for="validity">Validity Date:</label>
    <input type="date" id="validity" name="validity" disabled>
    <br><br>
<script>

function calculateValidity() {

    let dob = document.getElementById("dob").value;
    let government = document.getElementById("government").checked;
    let contractual = document.getElementById("contractual").checked;

    let validity = document.getElementById("validity");

    // Government selected
    if (government) {

        if (dob === "") {
            alert("Please enter Date of Birth first.");
            document.getElementById("government").checked = false;
            return;
        }

        let date = new Date(dob);

        // Add 60 years
        date.setFullYear(date.getFullYear() + 60);

        // Convert to YYYY-MM-DD
        let year = date.getFullYear();
        let month = String(date.getMonth() + 1).padStart(2, '0');
        let day = String(date.getDate()).padStart(2, '0');

        validity.value = `${year}-${month}-${day}`;

        // User cannot edit it
        validity.readOnly = true;
    }

    // Contractual selected
    else if (contractual) {

        // User has to enter validity manually
        validity.value = "";
        validity.disabled = false;
    }
}
</script>
<button type="button" onclick="addData()">ADD</button>

 </div>
</form> 
  </div>
<table border="1">

    <thead>

        <tr>
            <th>S.No</th>
            <th>First Name</th>
            <th>Middle Name</th>
            <th>Last Name</th>
            <th>Designation</th>
            <th>Identity No</th>
            <th>Gender</th>
            <th>DOB</th>
            <th>Mobile</th>
            <th>Email</th>
            <th>Directorate</th>
            <th>Region</th>
            <th>Employment</th>
            <th>Validity</th>
        </tr>

    </thead>

    <tbody id="tableBody">

    </tbody>

</table>

   
    
<script>
let employees = [];
function addData() {

    let gender = document.querySelector(
        'input[name="gender"]:checked'
    );

    let employment = document.querySelector(
        'input[name="employment"]:checked'
    );


    if (!gender) {

        alert("Please select Gender");

        return;

    }


    if (!employment) {

        alert("Please select Employment Type");

        return;

    }


    let employee = {

        identity: document.getElementById("identity").value,

        firstname: document.getElementById("firstname").value,

        middlename: document.getElementById("middlename").value,

        lastname: document.getElementById("lastname").value,

        designation: document.getElementById("designation").value,

        gender: gender.value,

        dob: document.getElementById("dob").value,

        mobile: document.getElementById("mobile").value,

        email: document.getElementById("email").value,

        directorate: document.getElementById("directorate").value,

        region: document.getElementById("region").value,

        employment: employment.value,

        validity: document.getElementById("validity").value

    };


    employees.push(employee);


    displayData();


    document.getElementById("employeeForm").reset();


    document.getElementById("region").disabled = true;

    document.getElementById("validity").disabled = true;

}
function displayData() {

    let table = document.getElementById("tableBody");

    table.innerHTML = "";


    employees.forEach(function(employee, index) {


        let row = table.insertRow();


        row.insertCell(0).innerHTML = index + 1;

        row.insertCell(1).innerHTML = employee.firstname;

        row.insertCell(2).innerHTML = employee.middlename;

        row.insertCell(3).innerHTML = employee.lastname;

        row.insertCell(4).innerHTML = employee.designation;

        row.insertCell(5).innerHTML = employee.identity;

        row.insertCell(6).innerHTML = employee.gender;

        row.insertCell(7).innerHTML = employee.dob;

        row.insertCell(8).innerHTML = employee.mobile;

        row.insertCell(9).innerHTML = employee.email;

        row.insertCell(10).innerHTML = employee.directorate;

        row.insertCell(11).innerHTML = employee.region;

        row.insertCell(12).innerHTML = employee.employment;

        row.insertCell(13).innerHTML = employee.validity;

    });
}
function submitAllEmployees() {

    if (employees.length === 0) {
        alert("Please add at least one employee first.");
        return;
    }

    let form = document.getElementById("employeeForm");

    // Create hidden input containing all employee data
    let hiddenInput = document.createElement("input");

    hiddenInput.type = "hidden";
    hiddenInput.name = "employees";
    hiddenInput.value = JSON.stringify(employees);

    form.appendChild(hiddenInput);

    // Submit the form to AddEmployeeServlet
    form.submit();
}
</script>
<br>
<div class="vf">
<button type="button" onclick="submitAllEmployees()" >
    Submit All Employees
</button>
   </div> 
</body>
</html>