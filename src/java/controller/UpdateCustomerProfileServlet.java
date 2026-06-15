package controller;
import db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class UpdateCustomerProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String fullName =
                request.getParameter("fullName");

        String mobile =
                request.getParameter("mobile");

        String address =
                request.getParameter("address");

        HttpSession session =
                request.getSession();

        String email =
                session.getAttribute("customerEmail")
                       .toString();

        Connection con = null;
        PreparedStatement ps = null;

        try {

            con = DBConnection.getConnection();

            ps = con.prepareStatement(
                "UPDATE customers SET full_name=?, mobile=?, address=? WHERE email=?"
            );

            ps.setString(1, fullName);
            ps.setString(2, mobile);
            ps.setString(3, address);
            ps.setString(4, email);

            int i = ps.executeUpdate();

            if(i > 0){

                session.setAttribute(
                    "customerName",
                    fullName
                );

                response.sendRedirect(
                    "customer-profile.jsp?success=1"
                );

            }else{

                response.sendRedirect(
                    "edit-profile.jsp?error=1"
                );
            }

        } catch(Exception e){

            e.printStackTrace();

            response.sendRedirect(
                "edit-profile.jsp?error=1"
            );

        } finally {

            try{
                if(ps!=null) ps.close();
                if(con!=null) con.close();
            }catch(Exception ex){}
        }
    }
}