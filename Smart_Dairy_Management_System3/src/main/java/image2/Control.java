package image2;


import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.sql.Blob;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;
import org.hibernate.engine.jdbc.BlobProxy;
import org.hibernate.query.Query;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.multipart.MultipartFile;

import io.swagger.v3.oas.annotations.parameters.RequestBody;
import jakarta.servlet.http.HttpServletResponse;

@Controller
public class Control {
	    ModelController h=new ModelController();
	
	    @RequestMapping("/User")
	    public String saveSellerFarmer(Model model,@ModelAttribute("d") User data,@RequestParam("f1") MultipartFile photo) throws IOException, SQLException {
	    	byte[] fileBytes = photo.getBytes();
	    	Blob imageblob1=BlobProxy.generateProxy(fileBytes);
	    		data.setFarmerphoto(imageblob1);
	    		
	        User farm = h.SaveSeller(data);
	        byte[] photoBytes = farm.getFarmerphoto().getBytes(1, (int) farm.getFarmerphoto().length());

	        // Convert byte array to Base64 string
	        String base64Image = Base64.getEncoder().encodeToString(photoBytes);

	        // Add Base64 string to the model
	        model.addAttribute("farmerphoto", base64Image);
            model.addAttribute("farmername",farm.getUserName());
	        return "SaveUserResponse.jsp";
	    }

	  private final String API_URL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key= AIzaSyBDhP_AP4I7nDgMgqkXHBr0Cz5B-UNH93M";

	    @PostMapping("/chatbotQuery")
	    @ResponseBody
	    public Map<String, Object> chatWithBot(@RequestParam("message") String userMessage) {
	        Map<String, Object> responseMap = new HashMap<>();
	        try {
	            RestTemplate restTemplate = new RestTemplate();

	            HttpHeaders headers = new HttpHeaders();
	            headers.setContentType(MediaType.APPLICATION_JSON);

	            // ✅ Gemini API expects "contents" not "messages"
	            Map<String, Object> part = new HashMap<>();
	            part.put("text", userMessage);

	            Map<String, Object> content = new HashMap<>();
	            content.put("role", "user");
	            content.put("parts", List.of(part));

	            Map<String, Object> requestBody = new HashMap<>();
	            requestBody.put("contents", List.of(content));

	            HttpEntity<Map<String, Object>> entity = new HttpEntity<>(requestBody, headers);

	            ResponseEntity<Map> apiResponse = restTemplate.postForEntity(API_URL, entity, Map.class);
	            System.out.println("API Response: " + apiResponse.getBody());

	            String botReply = "Bot did not respond properly";

	            // ✅ Gemini response format
	            if (apiResponse.getBody() != null 
	                    && apiResponse.getBody().get("candidates") != null) {
	                List<Map<String, Object>> candidates = (List<Map<String, Object>>) apiResponse.getBody().get("candidates");
	                if (!candidates.isEmpty()) {
	                    Map<String, Object> candidate = candidates.get(0);
	                    Map<String, Object> contentResponse = (Map<String, Object>) candidate.get("content");
	                    List<Map<String, Object>> parts = (List<Map<String, Object>>) contentResponse.get("parts");
	                    if (!parts.isEmpty()) {
	                        botReply = parts.get(0).get("text").toString();
	                    }
	                }
	            }

	            responseMap.put("status", true);
	            responseMap.put("message", botReply);

	        } catch (Exception e) {
	            e.printStackTrace();
	            responseMap.put("status", false);
	            responseMap.put("error", e.getMessage());
	        }

	        return responseMap;
	    }
	   
	    
	    @RequestMapping("/forgot")
	    public String forgetpassword(@RequestParam("a3") String type, @RequestParam("a1") String opuid, @RequestParam("a2") String password, HttpServletResponse response) throws IOException {
	        // Handling for SELLERFARMER
	        if (type.equals("User")) {
	            Configuration con = new Configuration().configure().addAnnotatedClass(User.class);
	            SessionFactory sessionFactory = con.buildSessionFactory();
	            Session session = sessionFactory.openSession();
	            User n = session.get(User.class, opuid); // Retrieve the SellerFarmer object
	            if (n != null) {
	                // Proceed only if the SellerFarmer object is found
	                Transaction tr = session.beginTransaction();
	                n.setPassword(password); // Set the new password
	                tr.commit();
	            } else {
	                // Handle the case where the SellerFarmer object is not found
	                PrintWriter out = response.getWriter();
	                out.println("User with the given ID not found.");
	                session.close();
	                return "Home.jsp"; // Or return an error page or redirect
	            }
	            session.close();
	        } 
	        // Handling for BUYERFARMER
	        else if (type.equals("operator")) {
	            Configuration con = new Configuration().configure().addAnnotatedClass(Operator.class);
	            SessionFactory sessionFactory = con.buildSessionFactory();
	            Session session = sessionFactory.openSession();
	            Operator n = session.get(Operator.class, opuid); // Retrieve the BuyerFarmer object
	            if (n != null) {
	                // Proceed only if the BuyerFarmer object is found
	                Transaction tr = session.beginTransaction();
	                n.setPassword(password); // Set the new password
	                tr.commit();
	            } else {
	                // Handle the case where the BuyerFarmer object is not found
	                PrintWriter out = response.getWriter();
	                out.println("BuyerFarmer with the given ID not found.");
	                session.close();
	                return "Home.jsp"; // Or return an error page or redirect
	            }
	            session.close();
	        } 
	        else {
	            // If the type doesn't match SELLERFARMER or BUYERFARMER
	            PrintWriter out = response.getWriter();
	            out.println("Invalid request. Please try again later.");
	            return "Home.jsp"; // Or an error page
	        }

	        // If everything goes well, return to home
	        return "Home.jsp";
	    }
   
	        
	    
	    
	    //Operator Controll
	    @RequestMapping("/Operator")
	    public String Operator(Model model,@ModelAttribute("d") Operator data){
	    	Operator  op = h.SaveOperator(data);
	        return "OperatorResponse.jsp";
	    }
	    
	    @RequestMapping(value="/Search", produces="application/json")
	    @ResponseBody
	    public List<MilkRecord> SearchUsers(@RequestParam("farmerId") String farmerId){
	        ModelController op = new ModelController();
	        return op.SearchUser(farmerId); // runtime value
	    }
	    
	    @RequestMapping(value = "/Delete", produces = "application/json")
	    @ResponseBody
	    public boolean deleteMilkRecord(@RequestParam("id") String id1) {
	        try {
	            // Convert id1 from String to int
	            int id = Integer.parseInt(id1);

	            // Call your ModelController method with int id
	            ModelController op = new ModelController();
	            return op.MilkRecordDelete(id);

	        } catch (NumberFormatException e) {
	            e.printStackTrace();
	            return false; // invalid id format
	        } catch (Exception e) {
	            e.printStackTrace();
	            return false; // any other error
	        }
	    }

          

	   
	  //  @RequestMapping("/MilkRate")
	    //public String SaveMilk(Model model,@ModelAttribute("d") MilkRecord data){
	    	 //System.out.println(data);
	    	//MilkRecord  op = h.SaveMilkRecode(data);
	      //  return "<h3>Store done succesfully<h3>";
	    //}
	    @RequestMapping("/MilkRate")
	    @ResponseBody
	    public String SaveMilk(@ModelAttribute("d") MilkRecord data) {
	        System.out.println(data);
	        h.SaveMilkRecode(data);
	       
	        return "<h3>Store done successfully</h3>";
	    }

	    @RequestMapping("/OperatorUpdate")
	    public String OperatorUpdate(Model model,@ModelAttribute("d") Operator data){
	    	Operator  op = h.SaveOperator(data);
	        return "operatorUpdateResponse.jsp";
	    }
	    
	    
	    
	    
	    //Operator
	/*  
	    @PostMapping("/MilkRecord")
	    @ResponseBody
	    public String saveMilk(@RequestBody ArrayList<MilkRecord> milkRecords) {
	        for (MilkRecord milk : milkRecords) {
	            h.SaveMilkRecode(milk);
	        }
	        return "Milk records saved successfully!";
	    }

	    */
	  
	    @RequestMapping("/SaveBooking")
	    public String saveBookingFarmer(Model model,@ModelAttribute("d") ProductBuy data){
	    	  ProductBuy n=h.SaveBookings(data);
	        return "Billing.jsp";
	    }
	    @RequestMapping("/saveAddress")
	    public String saveSellerAddress(Model model,@ModelAttribute("d") SellerAddress data){
	    	SellerAddress  buyer = h.SaveSellerAddress(data);
	    	
	        return "SellerAddressResponse.jsp";
	    }
	    @RequestMapping("/SaveAnimalproductAddress")
	    public String SaveAnimalProductAddress(Model model,@ModelAttribute("d")  AnimalProductBuy data){
	    	AnimalProductBuy  buyer = h.SaveAnimalProductAddress(data);
	    	
	        return "AnimalproductBilling.jsp";
	    }
	    
	    @RequestMapping("/")
	    public String saveWithdrawaldetail(Model model,@ModelAttribute("d") withdrawal data){
	    	withdrawal  buyer = h.SaveWithdrawalDetails(data);
	    	
	        return "Withdrawalresponse.jsp";
	    }
	    
	    
	    
	    @RequestMapping("/SaveProduct")
	    public String saveCrops(Model model,
	                            @ModelAttribute("d") Product data,
	                            @RequestParam("image1") MultipartFile photo,
	                            @RequestParam("image2") MultipartFile photo2,
	                            @RequestParam("uniqueid") String uniqueid,
	                            @RequestParam("image3") MultipartFile photo3,
	                            @RequestParam("a4") MultipartFile video1) throws IOException {

	        // Save crop data first
	        Product buyer = h.SaveProduct(data);
	        
	        // Handle image files and convert to Blob
	        if (!photo.isEmpty()) {
	            byte[] fileBytes = photo.getBytes();
	            Blob imageBlob1 = BlobProxy.generateProxy(fileBytes);
	            data.setStage1(imageBlob1);
	        }

	        if (!photo2.isEmpty()) {
	            byte[] fileBytes = photo2.getBytes();
	            Blob imageBlob2 = BlobProxy.generateProxy(fileBytes);
	            data.setStage2(imageBlob2);
	        }

	        if (!photo3.isEmpty()) {
	            byte[] fileBytes = photo3.getBytes();
	            Blob imageBlob3 = BlobProxy.generateProxy(fileBytes);
	            data.setStage3(imageBlob3);
	        }

	        if (!video1.isEmpty()) {
	            byte[] fileBytes = video1.getBytes();
	            Blob videoBlob = BlobProxy.generateProxy(fileBytes);
	            data.setVideo(videoBlob);  // Assuming the video is saved in the `video` field in Crops object
	        }
	        buyer.setUnique(uniqueid);
                 System.out.println(uniqueid);
	        // Save the updated crop data with images and video (if provided)
	        h.SaveProduct(data); // Save the updated data in the database if needed
              model.addAttribute("id",uniqueid);
	        // Add success message to the model
	       
	        // Return the response view
	        return "ProductSaveResponse.jsp";
	    }
	    @RequestMapping("/SaveAnimal")
	    public String saveCrops(Model model,
	                            @ModelAttribute("d") AnimalProduct data,
	                            @RequestParam("f1") MultipartFile photo
	                           ) throws IOException {

	        // Save crop data first
	        AnimalProduct buyer = h.SaveAnimalProduct(data);
	        
	        // Handle image files and convert to Blob
	        if (!photo.isEmpty()) {
	            byte[] fileBytes = photo.getBytes();
	            Blob imageBlob1 = BlobProxy.generateProxy(fileBytes);
	            data.setImage(imageBlob1);
	        }
                   h.SaveAnimalProduct(data);
	        return "AnimalProductResponse.jsp";
	    }
	    
	  
	    @RequestMapping("/verify")
	    public void Validate(@RequestParam("a1") String farmerid,@RequestParam("a2") String password,@RequestParam("a3") String type,HttpServletResponse response) throws IOException {
	    	System.out.println(farmerid);
	    	if("USERS".equalsIgnoreCase(type)) { // safer
	    	    Configuration con = new Configuration().configure().addAnnotatedClass(User.class);
	    	    SessionFactory sessionFactory = con.buildSessionFactory();
	    	    try (Session session = sessionFactory.openSession()) {
	    	        String hql = "FROM image2.User WHERE userid = :username AND password = :password";
	    	        Query<User> query = session.createQuery(hql, User.class);
	    	        query.setParameter("username", farmerid);
	    	        query.setParameter("password", password);
	    	        List<User> result = query.getResultList();
	    	        System.out.println(result);

	    	        if(result.isEmpty()) {
	    	            response.getWriter().println("Provide appropriate password");
	    	        } else {
	    	            response.sendRedirect("UserDashBoard2.jsp?userid=" + URLEncoder.encode(farmerid, "UTF-8"));
	    	        }
	    	    }
	    	}if(type.equals("OPERATOR")) {
	    		Configuration con=new Configuration().configure().addAnnotatedClass(Operator.class);
	    		SessionFactory session=con.buildSessionFactory();
	    		Session context=session.openSession();
	    		Transaction tr=context.beginTransaction();
	    		String hql = "FROM image2.Operator WHERE  OperatorId = :username AND password = :password";
	    		   Query<image2.Operator> list =context.createQuery(hql,Operator.class);
	    		   list.setParameter("username",farmerid);
	    		   list.setParameter("password",password);
	    		   List<image2.Operator> result=list.getResultList();
	    		   if(result.isEmpty()) {
	    			  PrintWriter out =response.getWriter();
	    			  out.println("provide approprite password");
	    		   }else {
	    			   response.sendRedirect("OperatorDashBoard.jsp?username=" + URLEncoder.encode(farmerid, "UTF-8") + "&password=" + URLEncoder.encode(password, "UTF-8"));
	    		   }

	    	  
	    }
	       
	       
	       
	    } 
	    
}
