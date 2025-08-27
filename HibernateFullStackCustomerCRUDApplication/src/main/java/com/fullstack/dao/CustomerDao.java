package com.fullstack.dao;

import java.security.Identity;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import com.fullstack.entity.Customer;

public class CustomerDao implements ICustomerDao {

	private SessionFactory factory = new Configuration().configure().buildSessionFactory();

	@Override
	public void createCustomer(Customer customer) {
		// TODO Auto-generated method stub
		Session session = factory.openSession();

		Transaction transaction = session.beginTransaction();

		session.save(customer);

		transaction.commit();
	}

	@Override
	public Customer findById(int custId) {
		// TODO Auto-generated method stub

		Session session = factory.openSession();
		return session.get(Customer.class, custId);
	}

	@Override
	public List<Customer> findAll() {
		// TODO Auto-generated method stub

		Session session = factory.openSession();
		return session.createQuery("from Customer").list();
	}

	@Override
	public void update(int custId, Customer customer) {
		// TODO Auto-generated method stub
		Session session = factory.openSession();

		Transaction transaction = session.beginTransaction();

		Customer customer1 = findById(custId);

		customer1.setCustName(customer.getCustName());

		customer1.setCustAddress(customer.getCustAddress());

		customer1.setCustContactNumber(customer.getCustContactNumber());

		customer1.setCustGender(customer.getCustGender());

		customer1.setCustDOB(customer.getCustDOB());

		customer1.setCustEmailId(customer.getCustEmailId());

		customer1.setCustPassword(customer.getCustPassword());

		session.update(customer1);

		transaction.commit();
	}

	@Override
	public void deleteById(int custId) {
		// TODO Auto-generated method stub
		Session session = factory.openSession();

		Transaction transaction = session.beginTransaction();

		Customer customer = findById(custId);

		session.delete(customer);

		transaction.commit();
	}

}
