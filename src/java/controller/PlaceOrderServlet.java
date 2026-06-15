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

public class PlaceOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            HttpSession session =
                    request.getSession(false);

            if(session == null ||
                    session.getAttribute("customerName") == null){

                response.sendRedirect(
                        "customer-login.jsp");

                return;
            }

            String customerName =
                    session.getAttribute(
                            "customerName").toString();

            String customerEmail =
                    session.getAttribute(
                            "customerEmail").toString();

            String mobile =
                    request.getParameter("mobile");

            String designName =
                    request.getParameter("designName");

            String fabric =
                    request.getParameter("fabric");

            double price =
                    Double.parseDouble(
                            request.getParameter("price"));

            double bust =
                    Double.parseDouble(
                            request.getParameter("bust"));

            double waist =
                    Double.parseDouble(
                            request.getParameter("waist"));

            double shoulder =
                    Double.parseDouble(
                            request.getParameter("shoulder"));

            double sleeve =
                    Double.parseDouble(
                            request.getParameter("sleeve"));

            double frontLength =
                    Double.parseDouble(
                            request.getParameter("frontLength"));

            double backLength =
                    Double.parseDouble(
                            request.getParameter("backLength"));

            String notes =
                    request.getParameter("notes");

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "INSERT INTO blouse_orders "
                    + "(customer_name,customer_email,mobile,"
                    + "design_name,fabric,price,"
                    + "bust,waist,shoulder,sleeve,"
                    + "front_length,back_length,"
                    + "notes)"
                    + " VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, customerName);
            ps.setString(2, customerEmail);
            ps.setString(3, mobile);
            ps.setString(4, designName);
            ps.setString(5, fabric);
            ps.setDouble(6, price);

            ps.setDouble(7, bust);
            ps.setDouble(8, waist);
            ps.setDouble(9, shoulder);
            ps.setDouble(10, sleeve);

            ps.setDouble(11, frontLength);
            ps.setDouble(12, backLength);

            ps.setString(13, notes);

            ps.executeUpdate();

            con.close();

            response.sendRedirect(
                    "customer-orders.jsp?success=1");

        } catch(Exception e){

            e.printStackTrace();

            response.sendRedirect(
                    "designer-blouse.jsp?error=1");
        }
    }
}