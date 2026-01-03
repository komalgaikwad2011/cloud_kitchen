<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<style>
.img-box
{
width:100%;
height:200px;
object-fit:cover;
border-radius:10px;
}
.navbar
{
display:flex;
align-items:center;
justify-content:space-around;
padding:10px;
background:#34495e;
}
.navbar a{
    display:block;
    color:white;
    padding:12px;
    text-decoration:none;
}
.navbar a:hover{
    background:#1abc9c;
}
.submit
{
background-color:green;
}
.remove
{
background-color:red;
}
.card_box
{
position:fixed;
padding:15px;
border-radius:8px;
box-shadow:0 0 10px rgba(0,0,0,0.2);
z-index:1000;
text-align:center;
background:#fff;
width:250px;

}
body
{
background-color:pink;
}
</style>
<body style="background-color:pink">
<section>
<div class="navbar">
<a href="first.jsp">home</a>
<a href="login.jsp">login</a>
<a href="contact.jsp">contact</a>

</div>


<%
    List<String> itemname = (List<String>) session.getAttribute("itemname");
    List<Integer> itemprice = (List<Integer>) session.getAttribute("itemprice");

    if (itemname == null) {
        itemname = new ArrayList<>();
        itemprice = new ArrayList<>();
        session.setAttribute("itemname", itemname);
        session.setAttribute("itemprice", itemprice);
    }

    // REMOVE LOGIC
    String removeIndex = request.getParameter("removeIndex");
    if (removeIndex != null) {
        int index = Integer.parseInt(removeIndex);
        if (index >= 0 && index < itemname.size()) {
            itemname.remove(index);
            itemprice.remove(index);
        }
    }

    // ADD LOGIC
    String name = request.getParameter("item_name");
    String price = request.getParameter("item_price");

    if (name != null && price != null) {
        itemname.add(name);
        itemprice.add(Integer.parseInt(price));
    }

    int total = 0;
    for (int p : itemprice) {
        total += p;
    }
%>



<div class="card_box">
    <h5><strong>Cart</strong></h5>

    <%
        for (int i = 0; i < itemname.size(); i++) {
    %>
        <form method="post">
            <p>
                <%= itemname.get(i) %> - ₹<%= itemprice.get(i) %>

                <input type="hidden" name="removeIndex" value="<%= i %>">
                <button type="submit" class="btn btn-danger btn-sm">
                    Remove
                </button>
            </p>
                    </form>
            
    <%
        }
    %>

    <hr>
    <p><strong>Total: ₹<%= total %></strong></p>

<form method="post">
    <input type="hidden" name="checkout" value="yes">
    <button type="submit" class="btn btn-success">Checkout</button>
</form>

</div>



<%
String checkout=request.getParameter("checkout");

if ("yes".equals(checkout)) 
{
  %>

    <fieldset style=background-color:grey;padding:20px;text-align:center;margin-top:100px;margin-left:100px;margin-right:100px;margin:-bottom:40px;>
    <form method="post">
    Enter customer_name<input type="text"name="customer_name"><br><br>
    Enter phone_no<input type="text"name="phone_no"><br><br>
    Enter addrs<input type="text"name="addrs"><br><br>
    <input type="submit"value="submit"style="background-color:green">
    </form>
    </fieldset>		
<% 
}
%>
     <% 
     String customer_name=request.getParameter("customer_name");
     String phone_no=request.getParameter("phone_no");
     String addrs=request.getParameter("addrs");
     

    	  try
    	  {
    		 Class.forName("com.mysql.cj.jdbc.Driver");
    	    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/login_details", "root", "");
            PreparedStatement pmt;
             
 	if(customer_name!=null&&phone_no!=null&&addrs!=null)
 	{
     String sql = "insert into order_detail(customer_name,phone_no,addrs,itemname,itemprice)VALUES(?,?,?,?,?)";
        pmt=con.prepareStatement(sql);
        
        for (int i=0;i<itemname.size();i++)
        {
            pmt.setString(1,customer_name);
            pmt.setString(2,phone_no);
            pmt.setString(3,addrs);
        	pmt.setString(4,itemname.get(i));
            pmt.setInt(5,itemprice.get(i));
            pmt.executeUpdate();
        }
       out.println("<script>alert('Order placed successfully');</script>");
 	} 
 	}catch(Exception e)
    	      {
    		  out.println(e);
    	      } 
%>



<div class="container">
<div class="row"style="text-align:center;">
<div class="col-md-2">
<form method="post">
<img src="images/photo9.jpg"class="img-box">
<p>Vada Pav</p>
<p><span class="rupee">&#8377;</span><span class="item-price">20</span></p>
<input type="hidden" value="Vada Pav"name="item_name">
<input type="hidden" value="20"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/bbbb.jpeg"class="img-box">
<p>Patiies</p>
<p><span class="rupee">&#8377;</span><span class="item-price">150</span></p>
<input type="hidden" value="Patiies"name="item_name">
<input type="hidden" value="150"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/cccc.jpeg"class="img-box">
<p>Samosa</p>
<p><span class="rupee">&#8377;</span><span class="item-price">60</span></p>
<input type="hidden" value="Samosa"name="item_name">
<input type="hidden" value="60"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/photo13.jpg"class="img-box">
<p>Bhakri</p>
<p><span class="rupee">&#8377;</span><span class="item-price">50</span></p>
<input type="hidden" value="Bhakri"name="item_name">
<input type="hidden" value="50"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/Puri-bhaji.jpg"class="img-box">
<p>Puri bhaji</p>
<p><span class="rupee">&#8377;</span><span class="item-price">150</span></p>
<input type="hidden" value="Puri bhaji"name="item_name">
<input type="hidden" value="150"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/photo11.jpg"class="img-box">
<p>Roti</p>
<p><span class="rupee">&#8377;</span><span class="item-price">40</span></p>
<input type="hidden" value="Roti"name="item_name">
<input type="hidden" value="40"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
</div>
</div>


<br>
<div class="container">
<div class="row"style="text-align:center;">
<div class="col-md-2">
<form method="post">
<img src="images/photo6.jpg"class="img-box">
<p>Pulav</p>
<p><span class="rupee">&#8377;</span><span class="item-price">70</span></p>
<input type="hidden" value="Pulav"name="item_name">
<input type="hidden" value="70"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/photo8.jpg"class="img-box">
<p>Rise</p>
<p><span class="rupee">&#8377;</span><span class="item-price">40</span></p>
<input type="hidden" value="Rise"name="item_name">
<input type="hidden" value="40"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/photo14.jpeg"class="img-box">
<p>Khichdi</p>
<p><span class="rupee">&#8377;</span><span class="item-price">50</span></p>
<input type="hidden" value="Khichdi"name="item_name">
<input type="hidden" value="50"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/dal-khichdi.jpg"class="img-box">
<p>Dal-bhat</p>
<p><span class="rupee">&#8377;</span><span class="item-price">90</span></p>
<input type="hidden" value="Dal-bhat"name="item_name">
<input type="hidden" value="90"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/photo4.jpg"class="img-box">
<p>Paneer</p>
<p><span class="rupee">&#8377;</span><span class="item-price">200</span></p>
<input type="hidden" value="paneer"name="item_name">
<input type="hidden" value="200"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/photo10.jpg"class="img-box">
<p>Pav-bhaji</p>
<p><span class="rupee">&#8377;</span><span class="item-price">100</span></p>
<input type="hidden" value="Pav-bhaji"name="item_name">
<input type="hidden" value="100"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
</div>
</div>



<br>
<div class="container1">
<div class="row"style="text-align:center;">
<div class="col-md-2">
<form method="post">
<img src="images/photo7.jpg"class="img-box">
<p>Biryani</p>
<p><span class="rupee">&#8377;</span><span class="item-price">120</span></p>
<input type="hidden" value="Biryani"name="item_name">
<input type="hidden" value="120"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/photo15.jpg"class="img-box">
<p>Fry Fish</p>
<p><span class="rupee">&#8377;</span><span class="item-price">140</span></p>
<input type="hidden" value="Fry Fish"name="item_name">
<input type="hidden" value="140"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/photo14.jpg"class="img-box">
<p>Meat</p>
<p><span class="rupee">&#8377;</span><span class="item-price">150</span></p>
<input type="hidden" value="Meat"name="item_name">
<input type="hidden" value="150"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/photo16.jpg"class="img-box">
<p>Egg</p>
<p><span class="rupee">&#8377;</span><span class="item-price">50</span></p>
<input type="hidden" value="Egg"name="item_name">
<input type="hidden" value="50"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/pakode.jpeg"class="img-box">
<p>pakode</p>
<p><span class="rupee">&#8377;</span><span class="item-price">50</span></p>
<input type="hidden" value="pakode"name="item_name">
<input type="hidden" value="50"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/photo31.jpg"class="img-box">
<p>paratha</p>
<p><span class="rupee">&#8377;</span><span class="item-price">70</span></p>
<input type="hidden" value="paratha"name="item_name">
<input type="hidden" value="70"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
</div>
</div>

<br>
<div class="container">
<div class="row"style="text-align:center;">
<div class="col-md-2">
<form method="post">
<img src="images/ladu.jpeg"class="img-box">
<p>ladu</p>
<p><span class="rupee">&#8377;</span><span class="item-price">120</span></p>
<input type="hidden" value="ladu"name="item_name">
<input type="hidden" value="120"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/gulab-jamun.jpg"class="img-box">
<p>Gulab-Jamun</p>
<p><span class="rupee">&#8377;</span><span class="item-price">150</span></p>
<input type="hidden" value="Gulab-Jamun"name="item_name">
<input type="hidden" value="150"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/jilebi.jpg"class="img-box">
<p>Jilebi</p>
<p><span class="rupee">&#8377;</span><span class="item-price">180</span></p>
<input type="hidden" value="Jilebi"name="item_name">
<input type="hidden" value="180"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/patties.jpeg"class="img-box">
<p>Shreekhand</p>
<p><span class="rupee">&#8377;</span><span class="item-price">200</span></p>
<input type="hidden" value="Shreekhand"name="item_name">
<input type="hidden" value="200"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/balushahi.jpg"class="img-box">
<p>Balushahi</p>
<p><span class="rupee">&#8377;</span><span class="item-price">150</span></p>
<input type="hidden" value="Balushahi"name="item_name">
<input type="hidden" value="150"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/barfi.jpg"class="img-box">
<p>Barfi</p>
<p><span class="rupee">&#8377;</span><span class="item-price">100</span></p>
<input type="hidden" value="Barfi"name="item_name">
<input type="hidden" value="100"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
</div>
</div>

<br>
<div class="container">
<div class="row"style="text-align:center;">
<div class="col-md-2">
<form method="post">
<img src="images/aaaa.jpeg"class="img-box">
<p>strawberry</p>
<p><span class="rupee">&#8377;</span><span class="item-price">200</span></p>
<input type="hidden" value="strawberry"name="item_name">
<input type="hidden" value="200"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/mastani2.jpg"class="img-box">
<p>Vanilla</p>
<p><span class="rupee">&#8377;</span><span class="item-price">220</span></p>
<input type="hidden" value="Vanilla"name="item_name">
<input type="hidden" value="220"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/mastani.jpg"class="img-box">
<p>Mastani</p>
<p><span class="rupee">&#8377;</span><span class="item-price">240</span></p>
<input type="hidden" value="Mastani"name="item_name">
<input type="hidden" value="240"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/butterscotch.jpg"class="img-box">
<p>Butterscotch</p>
<p><span class="rupee">&#8377;</span><span class="item-price">200</span></p>
<input type="hidden" value="Butterscotch"name="item_name">
<input type="hidden" value="200"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/chocalate.jpg"class="img-box">
<p>Chocalate</p>
<p><span class="rupee">&#8377;</span><span class="item-price">250</span></p>
<input type="hidden" value="Chocalate"name="item_name">
<input type="hidden" value="250"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/cornatto.jpg"class="img-box">
<p>Cornatto</p>
<p><span class="rupee">&#8377;</span><span class="item-price">280</span></p>
<input type="hidden" value="Cornatto"name="item_name">
<input type="hidden" value="280"name="item_price">
<input type="submit"name="action"value="add to card"class="submit">
</form>
</div>
</div>
</div>


<br>
<div class="container">
<div class="row"style="text-align:center;">
<div class="col-md-2">
<form method="post">
<img src="images/cake2.jpg"class="img-box">
<p>Wedding-cake</p>
<p><span class="rupee">&#8377;</span><span class="item-price">640</span></p>
<input type="hidden" value="Wedding-cake"name="item_name">
<input type="hidden" value="640"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/cake1.jpg"class="img-box">
<p>Normal-cake</p>
<p><span class="rupee">&#8377;</span><span class="item-price">400</span></p>
<input type="hidden" value="Normal-cake"name="item_name">
<input type="hidden" value="400"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/cake5.jpg"class="img-box">
<p>Tasty-cake</p>
<p><span class="rupee">&#8377;</span><span class="item-price">530</span></p>
<input type="hidden" value="Tasty-cake"name="item_name">
<input type="hidden" value="530"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/cake3.jpg"class="img-box">
<p>Chocolate Cake</p>
<p><span class="rupee">&#8377;</span><span class="item-price">550</span></p>
<input type="hidden" value="Chocolate Cake"name="item_name">
<input type="hidden" value="550"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/cake4.jpg"class="img-box">
<p>Pineapple Cake</p>
<p><span class="rupee">&#8377;</span><span class="item-price">450</span></p>
<input type="hidden" value="Pineapple Cake"name="item_name">
<input type="hidden" value="450"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/cake11.jpeg"class="img-box">
<p>Ice-cake</p>
<p><span class="rupee">&#8377;</span><span class="item-price">550</span></p>
<input type="hidden" value="Ice-cake"name="item_name">
<input type="hidden" value="550"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
</div>
</div>
</section>


<br>
<div class="container">
<div class="row"style="text-align:center;">
<div class="col-md-2">
<form method="post">
<img src="images/kanda-bhakri.jpg"class="img-box">
<p>kanda-bhakri</p>
<p><span class="rupee">&#8377;</span>100</p>
<input type="hidden" value="kanda-bhakri"name="item_name">
<input type="hidden" value="100"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/rice-noodles.png"class="img-box">
<p>rice-noodles</p>
<p><span class="rupee">&#8377;</span>140</p>
<input type="hidden" value="rice-noodles"name="item_name">
<input type="hidden" value="140"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/hakka-noodles.jpg"class="img-box">
<p>hakka-noodles</p>
<p><span class="rupee">&#8377;</span>160</p>
<input type="hidden" value="hakka-noodles"name="item_name">
<input type="hidden" value="160"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/glass-noodles.jpg"class="img-box">
<p>glass-noodles</p>
<p><span class="rupee">&#8377;</span>150</p>
<input type="hidden" value="glass-noodles"name="item_name">
<input type="hidden" value="150"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/foodd8.jpg"class="img-box">
<p>Pizaa</p>
<p><span class="rupee">&#8377;</span>250</p>
<input type="hidden" value="pizza"name="item_name">
<input type="hidden" value="250"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
<div class="col-md-2">
<form method="post">
<img src="images/food8.jpg"class="img-box">
<p>paneer tikka paratha role</p>
<p><span class="rupee">&#8377;</span>550</p>
<input type="hidden" value="paneer tikka paratha role"name="item_name">
<input type="hidden" value="550"name="item_price">
<input type="submit"value="add to card"class="submit">
</form>
</div>
</div>
</div>
</section>






</body>
</html>