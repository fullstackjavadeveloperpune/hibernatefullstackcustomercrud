package com.fullstack.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

import com.fullstack.entity.Customer;
import com.fullstack.service.CustomerService;
import com.fullstack.service.ICustomerService;

/**
 * Servlet implementation class CustomerController
 */
@WebServlet("/CustomerController")
public class CustomerController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public CustomerController() {
		super();
		// TODO Auto-generated constructor stub
	}

	ICustomerService customerService = new CustomerService();

	String SHOWDATA_PAGE = "/show.jsp";

	String EDITDATA_PAGE = "/edit.jsp";

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		// response.getWriter().append("Served at: ").append(request.getContextPath());

		String redirect = "";

		String action = request.getParameter("action");

		String custName = request.getParameter("custname");

		if (action.equals("signup") && custName != null) {

			String custAddress = request.getParameter("custaddress");

			long custContactNumber = Long.valueOf(request.getParameter("custcontactnumber"));

			String custGender = request.getParameter("custgender");

			Date custDOB = null;

			SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");

			try {
				custDOB = dateFormat.parse(request.getParameter("custdob"));
			} catch (ParseException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}

			String custEmailId = request.getParameter("custemailid");

			String custPassword = request.getParameter("custpassword");

			Customer customer = new Customer(custName, custAddress, custContactNumber, custGender, custDOB, custEmailId,
					custPassword);

			customerService.createCustomer(customer);

			request.setAttribute("custList", customerService.findAll());

			redirect = SHOWDATA_PAGE;

		} else if (action.equals("edit_form")) {
			redirect = EDITDATA_PAGE;
		} else if (action.equals("edit")) {

			int custId = Integer.parseInt(request.getParameter("custid"));

			String customerName = request.getParameter("custname");

			String custAddress = request.getParameter("custaddress");

			long custContactNumber = Long.valueOf(request.getParameter("custcontactnumber"));

			String custGender = request.getParameter("custgender");

			Date custDOB = null;

			SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");

			try {
				custDOB = dateFormat.parse(request.getParameter("custdob"));
			} catch (ParseException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}

			String custEmailId = request.getParameter("custemailid");

			String custPassword = request.getParameter("custpassword");

			Customer customer = new Customer(customerName, custAddress, custContactNumber, custGender, custDOB,
					custEmailId, custPassword);

			customerService.update(custId, customer);

			request.setAttribute("custList", customerService.findAll());

			redirect = SHOWDATA_PAGE;

		} else if (action.equals("deletebyid")) {

			int custId = Integer.parseInt(request.getParameter("custid"));

			customerService.deleteById(custId);

			request.setAttribute("custList", customerService.findAll());

			redirect = SHOWDATA_PAGE;

		}

		RequestDispatcher dispatcher = request.getRequestDispatcher(redirect);
		dispatcher.forward(request, response);

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
