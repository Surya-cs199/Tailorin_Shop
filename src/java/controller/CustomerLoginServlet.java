package controller;

import db.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class CustomerLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                    "SELECT * FROM customers WHERE email=? AND password=?";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                HttpSession session =
                        request.getSession();

                session.setAttribute(
                        "customerId",
                        rs.getInt("customer_id"));

                session.setAttribute(
                        "customerName",
                        rs.getString("full_name"));

                session.setAttribute(
                        "customerEmail",
                        rs.getString("email"));

                response.sendRedirect(
                        "customer-dashboard.jsp");

            } else {

                response.sendRedirect(
                        "customer-login.jsp?error=invalid");

            }

            con.close();

        } catch(Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "customer-login.jsp?error=server");

        }
    }
}