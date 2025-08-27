<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer List</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #1e3c72, #8e44ad); /* Same gradient */
        min-height: 100vh;
        display: flex;
        flex-direction: column;
    }

    .container {
        flex: 1;
        display: flex;
        justify-content: center;
        align-items: flex-start;
        padding: 40px 20px;
    }

    .card {
        background: #ffffff;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
        width: 100%;
        max-width: 1100px;
        animation: fadeIn 0.8s ease-in-out;
        overflow: hidden;
    }

    .card-header {
        background: #ff9800; /* Orange accent */
        color: white;
        padding: 15px 25px;
        font-size: 20px;
        font-weight: bold;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .card-header a {
        background: white;
        color: #ff9800;
        padding: 8px 14px;
        border-radius: 8px;
        text-decoration: none;
        font-size: 14px;
        font-weight: bold;
        transition: 0.3s;
    }

    .card-header a:hover {
        background: #f1f1f1;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        font-size: 14px;
    }

    thead {
        background: #212121;
        color: white;
    }

    th, td {
        padding: 12px 15px;
        text-align: center;
        border-bottom: 1px solid #e0e0e0;
    }

    tbody tr:hover {
        background: #f9f9f9;
        transition: 0.3s;
    }

    .btn {
        padding: 6px 12px;
        border-radius: 6px;
        font-size: 13px;
        text-decoration: none;
        font-weight: bold;
        transition: 0.3s;
    }

    .btn-warning {
        background: #ffc107;
        color: #212121;
    }

    .btn-warning:hover {
        background: #e0a800;
    }

    .btn-danger {
        background: #dc3545;
        color: white;
    }

    .btn-danger:hover {
        background: #b02a37;
    }

    /* Footer */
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

    <div class="container">
        <div class="card">
            <div class="card-header">
                <span>📋 List of Customers</span>
                <a href="index.jsp">➕ Add Customer</a>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>Id</th>
                                <th>Name</th>
                                <th>Address</th>
                                <th>Contact Number</th>
                                <th>Gender</th>
                                <th>DOB</th>
                                <th>Email</th>
                                <th>Password</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="customer" items="${custList}">
                                <tr>
                                    <td>${customer.custId}</td>
                                    <td>${customer.custName}</td>
                                    <td>${customer.custAddress}</td>
                                    <td>${customer.custContactNumber}</td>
                                    <td>${customer.custGender}</td>
                                    <td><fmt:formatDate value="${customer.custDOB}" type="date" pattern="dd-MM-yyyy" /></td>
                                    <td>${customer.custEmailId}</td>
                                    <td>${customer.custPassword}</td>
                                    <td>
                                        <a href="CustomerController?action=edit_form&custid=${customer.custId}" class="btn btn-warning">✏️ Edit</a>
                                        <a href="CustomerController?action=deletebyid&custid=${customer.custId}" class="btn btn-danger">🗑️ Delete</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <div class="footer">
        © Full Stack Java Developer @2025 | Developed By <b>Kiran Jadhav</b>
    </div>

</body>
</html>
