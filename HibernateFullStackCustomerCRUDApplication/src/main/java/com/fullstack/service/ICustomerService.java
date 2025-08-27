package com.fullstack.service;

import java.util.List;

import com.fullstack.entity.Customer;

public interface ICustomerService {

	void createCustomer(Customer customer);

	Customer findById(int custId);

	List<Customer> findAll();

	void update(int custId, Customer customer);

	void deleteById(int custId);

}
