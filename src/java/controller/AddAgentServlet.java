package controller;

import db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AddAgentServlet extends HttpServlet {
@Override
protected void doPost(
        HttpServletRequest request,
        HttpServletResponse response)
        throws ServletException, IOException {

    String fullName =
            request.getParameter("full_name");

    String email =
            request.getParameter("email");

    String password =
            request.getParameter("password");

    String mobile =
            request.getParameter("mobile");

    Connection con = null;
    PreparedStatement ps = null;

    try {

        con = DBConnection.getConnection();

        ps = con.prepareStatement(
            "INSERT INTO agents(full_name,email,password,mobile) VALUES(?,?,?,?)"
        );

        ps.setString(1, fullName);
        ps.setString(2, email);
        ps.setString(3, password);
        ps.setString(4, mobile);

        int result = ps.executeUpdate();

        if(result > 0){

            response.sendRedirect(
                "admin.jsp?success=1"
            );

        }else{

            response.sendRedirect(
                "admin.jsp?error=1"
            );

        }

    } catch(Exception e){

        e.printStackTrace();

        response.sendRedirect(
            "admin.jsp?error=1"
        );

    } finally {

        try{
            if(ps != null) ps.close();
            if(con != null) con.close();
        }catch(Exception ex){}

    }
}

}
