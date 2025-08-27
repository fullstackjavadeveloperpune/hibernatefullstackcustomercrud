<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Registration</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #1e3c72, #8e44ad); /* Blue → Purple gradient */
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
        border-color: #ff9800; /* Orange accent */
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

    /* Footer */
    .footer {
        background: #000000; /* Black footer */
        color: #f5f5f5;
        text-align: center;
        padding: 15px;
        font-size: 13px;
        letter-spacing: 0.5px;
    }

    .footer b {
        color: #ff9800; /* Orange highlight */
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
    <div class="container">
        <div class="form-box">
            <h2>Customer Registration</h2>
            <form action="CustomerController" method="post">
            
            <input type="hidden" name="action" value="signup">
                <div class="form-group">
                    <label for="custName">Customer Name</label>
                    <input type="text" id="custName" name="custname" required>
                </div>

                <div class="form-group">
                    <label for="custAddress">Customer Address</label>
                    <input type="text" id="custAddress" name="custaddress" required>
                </div>

                <div class="form-group">
                    <label for="custContact">Contact Number</label>
                    <input type="text" id="custContact" name="custcontactnumber" required>
                </div>

                <div class="form-group">
                    <label>Gender</label>
                    <div class="gender-options">
                        <label><input type="radio" name="custgender" value="Male" required> Male</label>
                        <label><input type="radio" name="custgender" value="Female"> Female</label>
                        <label><input type="radio" name="custgender" value="Other"> Other</label>
                    </div>
                </div>

                <div class="form-group">
                    <label for="custDob">Date of Birth</label>
                    <input type="date" id="custDob" name="custdob" required>
                </div>

                <div class="form-group">
                    <label for="custEmail">Email ID</label>
                    <input type="email" id="custEmail" name="custemailid" required>
                </div>

                <div class="form-group">
                    <label for="custPassword">Password</label>
                    <input type="password" id="custPassword" name="custpassword" required>
                </div>

                <button type="submit" class="btn">Register</button>
            </form>
        </div>
    </div>

    <div class="footer">
        © Full Stack Java Developer @2025 | Developed By <b>Kiran Jadhav</b>
    </div>
</body>
</html>
