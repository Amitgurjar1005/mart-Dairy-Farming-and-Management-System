package image2;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;

public class ModelController {
	public User SaveSeller(User data) {
	Configuration con=new Configuration().configure().addAnnotatedClass(User.class);
	SessionFactory session=con.buildSessionFactory();
	Session context=session.openSession();
	Transaction tr=context.beginTransaction();
	
	   context.saveOrUpdate(data);
	   tr.commit();
	   session.close();
	return data; 
}
	public User SearchUserProfile(String userid) {
	    Configuration con = new Configuration().configure().addAnnotatedClass(User.class);
	    SessionFactory session = con.buildSessionFactory();
	    Session context = session.openSession();
	    Transaction tr = context.beginTransaction();

	    String hql = "FROM User WHERE userid = :farmer";
	    Query<User> q = context.createQuery(hql, User.class);
	    q.setParameter("farmer", userid);

	    User user = null;
	    if (!q.getResultList().isEmpty()) {
	        user = q.getResultList().get(0); // get first result
	    }

	    tr.commit();
	    context.close();
	    return user;
	}

	
	
	public User UserInformation(String userid) {
		Configuration con=new Configuration().configure().addAnnotatedClass(User.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		User  data = context.get(User.class, userid);
		Transaction tr=context.beginTransaction();
	
		return data;
		
	}
	//operator method
	public Operator SearchOperator(String OperatorId) {
		Configuration con=new Configuration().configure().addAnnotatedClass(Operator.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Operator  data = context.get(Operator.class,OperatorId);
		Transaction tr=context.beginTransaction();
	
		return data;
		
	}
	
	//Operotar data 
	public Operator SaveOperator(Operator data) {
	Configuration con=new Configuration().configure().addAnnotatedClass(Operator.class);
	SessionFactory session=con.buildSessionFactory();
	Session context=session.openSession();
	Transaction tr=context.beginTransaction();
	
	   context.saveOrUpdate(data);
	   tr.commit();
	   session.close();
	return data;
   }
	
	public MilkRecord SaveMilkRecode(MilkRecord data) {
	Configuration con=new Configuration().configure().addAnnotatedClass(MilkRecord.class);
	SessionFactory session=con.buildSessionFactory();
	Session context=session.openSession();
	Transaction tr=context.beginTransaction();
	
	   context.saveOrUpdate(data);
	   tr.commit();
	   session.close();
	return data;
		
}
	

	public Product SaveProduct(Product data) {
	Configuration con=new Configuration().configure().addAnnotatedClass(Product.class);
	SessionFactory session=con.buildSessionFactory();
	Session context=session.openSession();
	Transaction tr=context.beginTransaction();
	
	   context.saveOrUpdate(data);
	   tr.commit();
	   session.close();
	return data;
		
}
	//operator end

	public ProductBuy SaveBookings(ProductBuy data) {
		Configuration con=new Configuration().configure().addAnnotatedClass(ProductBuy.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		
		   context.saveOrUpdate(data);
		   tr.commit();
		   session.close();
		return data;
			
	}
	public AnimalProduct SaveAnimalProduct(AnimalProduct data) {
		Configuration con=new Configuration().configure().addAnnotatedClass(AnimalProduct.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		
		   context.saveOrUpdate(data);
		   tr.commit();
		   session.close();
		return data;
			
	}
	
	public SellerAddress SaveSellerAddress(SellerAddress data) {
		Configuration con=new Configuration().configure().addAnnotatedClass(SellerAddress.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		
		   context.saveOrUpdate(data);
		   tr.commit();
		   session.close();
		return data;
			
	}
	public AnimalProductBuy SaveAnimalProductAddress(AnimalProductBuy data) {
		Configuration con=new Configuration().configure().addAnnotatedClass(AnimalProductBuy.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		
		   context.saveOrUpdate(data);
		   tr.commit();
		   session.close();
		return data;
			
	}
	public withdrawal SaveWithdrawalDetails(withdrawal data) {
		Configuration con=new Configuration().configure().addAnnotatedClass(withdrawal.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		
		   context.saveOrUpdate(data);
		   tr.commit();
		   session.close();
		return data;
			
	}
	public SellerAddress SearchSellerAddress(String farmerid) {
		Configuration con=new Configuration().configure().addAnnotatedClass(SellerAddress.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		SellerAddress data = context.get(SellerAddress.class,farmerid);
		   tr.commit();
		   session.close();
		return data;
			
	}
	public List<MilkRecord> SearchUser(String Farmerid) {
		Configuration con=new Configuration().configure().addAnnotatedClass(MilkRecord.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		String hql="FROM MilkRecord WHERE userid= :farmer";
		 Query<MilkRecord> q = context.createQuery(hql,MilkRecord.class);
		 q.setParameter("farmer", Farmerid);
		List<MilkRecord> m=q.getResultList();
		tr.commit();
		context.close();
		      return m;
	}
	public List<MilkRecord> MilkRecordUser(String userid) {
		Configuration con=new Configuration().configure().addAnnotatedClass(MilkRecord.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		String hql="FROM MilkRecord WHERE userid= :farmer";
		 Query<MilkRecord> q = context.createQuery(hql,MilkRecord.class);
		 q.setParameter("farmer", userid);
		List<MilkRecord> m=q.getResultList();
		tr.commit();
		context.close();
		      return m;
	}

	
	public boolean MilkRecordDelete(int id) {
	    // Configure and open session
	    Configuration con = new Configuration().configure().addAnnotatedClass(MilkRecord.class);
	    SessionFactory sessionFactory = con.buildSessionFactory();
	    Session session = sessionFactory.openSession();
	    Transaction tr = null;
	    boolean deleted = false;

	    try {
	        tr = session.beginTransaction();

	        // HQL delete query
	        String hql = "DELETE FROM MilkRecord WHERE id1 = :id";
	        Query<?> query = session.createQuery(hql);
	        query.setParameter("id", id);

	        int result = query.executeUpdate(); // returns number of rows affected
	        tr.commit();

	        deleted = (result > 0); // true if at least 1 row deleted
	    } catch (Exception e) {
	        if (tr != null) tr.rollback();
	        e.printStackTrace();
	    } finally {
	        session.close();
	        sessionFactory.close();
	    }

	    return deleted;
	}

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	public AnimalProduct AnimalProductDetail(int productid) {
	    Configuration con = new Configuration().configure().addAnnotatedClass(AnimalProduct.class);
	    SessionFactory sessionFactory = con.buildSessionFactory();
	    Session session = sessionFactory.openSession();
	    Transaction tr = session.beginTransaction();

	    String hql = "FROM AnimalProduct WHERE productid = :productid";
	    Query<AnimalProduct> q = session.createQuery(hql, AnimalProduct.class);
	    q.setParameter("productid", productid);

	    AnimalProduct product = q.uniqueResult();  // single result or null

	    tr.commit();
	    session.close();
	    sessionFactory.close();

	    return product;
	}

	
	
	public List<User> totalUsers(String operatorid) {
	    // Ideally SessionFactory should be a singleton and injected, not built here
	    Configuration con = new Configuration().configure().addAnnotatedClass(User.class);
	    SessionFactory sessionFactory = con.buildSessionFactory();
	    
	    Session session = sessionFactory.openSession();
	    List<User> users = null;
	    
	    try {
	        String hql = "FROM User WHERE operatorid = :operatorid";
	        Query<User> query = session.createQuery(hql, User.class);
	        query.setParameter("operatorid", operatorid); // bind parameter

	        users = query.getResultList();
	    } finally {
	        session.close();
	    }
	    
	    return users;
	}

	
	public List<AnimalProduct> TotalAnimalproduct() {
		Configuration con=new Configuration().configure().addAnnotatedClass(AnimalProduct.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		String hql="FROM AnimalProduct";
		 Query<AnimalProduct> q = context.createQuery(hql,AnimalProduct.class);
		
		List<AnimalProduct> m=q.getResultList();
		tr.commit();
		context.close();
		      return m;
	}
	public List<Product> TotalProduct() {
		Configuration con=new Configuration().configure().addAnnotatedClass(Product.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		String hql="FROM Product";
		 Query<Product> q = context.createQuery(hql,Product.class);
		
		List<Product> m=q.getResultList();
		tr.commit();
		context.close();
		      return m;
	}
	
	public Product ProductFullDetail(int id) {
	    Configuration con = new Configuration().configure().addAnnotatedClass(Product.class);
	    SessionFactory session = con.buildSessionFactory();
	    Session context = session.openSession();
	    Transaction tr = context.beginTransaction();

	    String hql = "FROM Product p WHERE p.productid = :id";
	    Query<Product> q = context.createQuery(hql, Product.class);
	    q.setParameter("id", id);

	    Product product = null;
	    List<Product> m = q.getResultList();
	    if (m != null && !m.isEmpty()) {
	        product = m.get(0);   // take first result
	    }

	    tr.commit();
	    context.close();
	    session.close(); // also close session factory in real apps

	    return product;
	}

	
/*	public List<SellerFarmer> allData() {
		Configuration con=new Configuration().configure().addAnnotatedClass(SellerFarmer.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		 Query<SellerFarmer> q = context.createQuery("from SellerFarmer",SellerFarmer.class);
		List<SellerFarmer> m=q.getResultList();
		tr.commit();
		context.close();
		      return m;
	}*/
	
	public List<Product> Cropsname(String Farmerid) {
		Configuration con=new Configuration().configure().addAnnotatedClass(Product.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		String hql="FROM Crops WHERE farmerid = :farmer";
		 Query<Product> q = context.createQuery(hql,Product.class);
		 q.setParameter("farmer", Farmerid);
		List<Product> m=q.getResultList();
		tr.commit();
		context.close();
		      return m;
	}
	/*
	public List<bookingdata2> bookingdata(String customerid) {
		Configuration con=new Configuration().configure().addAnnotatedClass(bookingdata2.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		String hql="FROM bookingdata2 WHERE customerid = :farmer";
		 Query<bookingdata2> q = context.createQuery(hql,bookingdata2.class);
		 q.setParameter("farmer", customerid);
		List<bookingdata2> m=q.getResultList();
		tr.commit();
		context.close();
		      return m;
	}*/
	
	/*
	public List<bookingdata2> bookingdata2(String farmerid) {
		Configuration con=new Configuration().configure().addAnnotatedClass(bookingdata2.class);
		SessionFactory session=con.buildSessionFactory();
		Session context=session.openSession();
		Transaction tr=context.beginTransaction();
		String hql="FROM bookingdata2 WHERE farmerid = :farmer";
		 Query<bookingdata2> q = context.createQuery(hql,bookingdata2.class);
		 q.setParameter("farmer", farmerid);
		List<bookingdata2> m=q.getResultList();
		tr.commit();
		context.close();
		      return m;
	}
	*/
		 
}