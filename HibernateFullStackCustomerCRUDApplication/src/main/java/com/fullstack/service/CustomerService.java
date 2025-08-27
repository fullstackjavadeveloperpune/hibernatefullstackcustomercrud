package com.fullstack.service;

import java.util.List;

import com.fullstack.dao.CustomerDao;
import com.fullstack.dao.ICustomerDao;
import com.fullstack.entity.Customer;

public class CustomerService implements ICustomerService {

	ICustomerDao customerDao = new CustomerDao();

	@Override
	public void createCustomer(Customer customer) {
		// TODO Auto-generated method stub
		customerDao.createCustomer(customer);
	}

	@Override
	public Customer findById(int custId) {
		// TODO Auto-generated method stub
		return customerDao.findById(custId);
	}

	@Override
	public List<Customer> findAll() {
		// TODO Auto-generated method stub
		return customerDao.findAll();
	}

	@Override
	public void update(int custId, Customer customer) {
		// TODO Auto-generated method stub
		customerDao.update(custId, customer);
	}

	@Override
	public void deleteById(int custId) {
		// TODO Auto-generated method stub
		customerDao.deleteById(custId);
	}

}
