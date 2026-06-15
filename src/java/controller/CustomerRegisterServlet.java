package controller;

import db.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class CustomerRegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");

        Connection con = null;
        PreparedStatement ps = null;

        try {

            con = DBConnection.getConnection();

            String sql =
                "INSERT INTO customers(full_name,email,mobile,password) "
              + "VALUES(?,?,?,?)";

            ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, password);

            int i = ps.executeUpdate();

            if(i > 0){

                response.sendRedirect(
                    "customer-login.jsp?msg=registered"
                );

            }else{

                response.sendRedirect(
                    "customer-register.jsp?error=failed"
                );

            }

        }catch(Exception e){

    response.setContentType("text/html");

    e.printStackTrace(response.getWriter());

}

      finally {

            try{

                if(ps != null)
                    ps.close();

                if(con != null)
                    con.close();

            }catch(Exception e){
                e.printStackTrace();
            }

        }
    }
}