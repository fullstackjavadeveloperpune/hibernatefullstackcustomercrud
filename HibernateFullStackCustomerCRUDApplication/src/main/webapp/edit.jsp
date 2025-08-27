<%@page import="com.fullstack.service.ICustomerService"%>
<%@page import="com.fullstack.service.CustomerService"%>
<%@page import="com.fullstack.entity.Customer"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Customer</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #1e3c72, #8e44ad);
        min-height: 100vh;
        display: flex;
        flex-direction: column;
    }

    .container {
        flex: 1;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .form-box {
        background: #ffffff;
        padding: 35px;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
        width: 420px;
        text-align: left;
        animation: fadeIn 0.8s ease-in-out;
    }

    .form-box h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #212121;
    }

    .form-group {
        margin-bottom: 15px;
    }

    .form-group label {
        display: block;
        font-weight: bold;
        margin-bottom: 6px;
        color: #424242;
    }

    .form-group input[type="text"],
    .form-group input[type="email"],
    .form-group input[type="password"],
    .form-group input[type="date"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 14px;
        outline: none;
    }

    .form-group input:focus {
        border-color: #ff9800;
        box-shadow: 0 0 6px rgba(255, 152, 0, 0.5);
    }

    .gender-options {
        display: flex;
        gap: 15px;
        margin-top: 6px;
    }

    .gender-options label {
        font-weight: normal;
        color: #333;
    }

    .btn {
        width: 100%;
        padding: 12px;
        background-color: #ff9800;
        border: none;
        border-radius: 8px;
        color: white;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: background 0.3s;
    }

    .btn:hover {
        background-color: #e68900;
    }

    .footer {
        background: #000000;
        color: #f5f5f5;
        text-align: center;
        padding: 15px;
        font-size: 13px;
        letter-spacing: 0.5px;
    }

    .footer b {
        color: #ff9800;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
<%
    Customer customer = new Customer();
    ICustomerService customerService = new CustomerService();
    String uid = request.getParameter("custid");
    if (uid != null) {
        int id = Integer.parseInt(uid);
        customer = customerService.findById(id);
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd"); // for input[type="date"]
        String dob = sdf.format(customer.getCustDOB());
%>

    <div class="container">
        <div class="form-box">
            <h2>Edit Customer</h2>
            <form method="post" action="CustomerController">
                <input type="hidden" name="action" value="edit">
                
                <div class="form-group">
                    <label for="custId">Customer ID</label>
                    <input type="text" id="custId" name="custid" value="<%=customer.getCustId()%>" readonly>
                </div>

                <div class="form-group">
                    <label for="custName">Customer Name</label>
                    <input type="text" id="custName" name="custname" value="<%=customer.getCustName()%>" required>
                </div>

                <div class="form-group">
                    <label for="custAddress">Customer Address</label>
                    <input type="text" id="custAddress" name="custaddress" value="<%=customer.getCustAddress()%>" required>
                </div>

                <div class="form-group">
                    <label for="custContact">Contact Number</label>
                    <input type="text" id="custContact" name="custcontactnumber" value="<%=customer.getCustContactNumber()%>" required>
                </div>

                <div class="form-group">
                    <label>Gender</label>
                    <div class="gender-options">
                        <label><input type="radio" name="custgender" value="Male" <%= "Male".equals(customer.getCustGender()) ? "checked" : "" %>> Male</label>
                        <label><input type="radio" name="custgender" value="Female" <%= "Female".equals(customer.getCustGender()) ? "checked" : "" %>> Female</label>
                        <label><input type="radio" name="custgender" value="Other" <%= "Other".equals(customer.getCustGender()) ? "checked" : "" %>> Other</label>
                    </div>
                </div>

                <div class="form-group">
                    <label for="custDob">Date of Birth</label>
                    <input type="date" id="custDob" name="custdob" value="<%=dob%>" required>
                </div>

                <div class="form-group">
                    <label for="custEmail">Email ID</label>
                    <input type="email" id="custEmail" name="custemailid" value="<%=customer.getCustEmailId()%>" required>
                </div>

                <div class="form-group">
                    <label for="custPassword">Password</label>
                    <input type="password" id="custPassword" name="custpassword" value="<%=customer.getCustPassword()%>" required>
                </div>

                <button type="submit" class="btn">Update</button>
            </form>
        </div>
    </div>

    <div class="footer">
        © Full Stack Java Developer @2025 | Developed By <b>Kiran Jadhav</b>
    </div>

<%
    } else {
        out.println("<h3 style='color:white;text-align:center;'>Customer ID Not Found</h3>");
    }
%>
</body>
</html>
