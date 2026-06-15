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

public class UpdateMeasurementsServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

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

        HttpSession session =
                request.getSession();

        String customerEmail =
                session.getAttribute("customerEmail")
                       .toString();

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            // Check whether record exists

            ps = con.prepareStatement(
                "SELECT measurement_id FROM customer_measurements WHERE customer_email=?"
            );

            ps.setString(1, customerEmail);

            rs = ps.executeQuery();

            if(rs.next()){

                rs.close();
                ps.close();

                // Update existing record

                ps = con.prepareStatement(
                    "UPDATE customer_measurements SET bust=?, waist=?, shoulder=?, sleeve=?, front_length=?, back_length=? WHERE customer_email=?"
                );

                ps.setDouble(1, bust);
                ps.setDouble(2, waist);
                ps.setDouble(3, shoulder);
                ps.setDouble(4, sleeve);
                ps.setDouble(5, frontLength);
                ps.setDouble(6, backLength);
                ps.setString(7, customerEmail);

                ps.executeUpdate();

            }else{

                rs.close();
                ps.close();

                // Insert new record

                ps = con.prepareStatement(
                    "INSERT INTO customer_measurements(customer_email,bust,waist,shoulder,sleeve,front_length,back_length) VALUES(?,?,?,?,?,?,?)"
                );

                ps.setString(1, customerEmail);
                ps.setDouble(2, bust);
                ps.setDouble(3, waist);
                ps.setDouble(4, shoulder);
                ps.setDouble(5, sleeve);
                ps.setDouble(6, frontLength);
                ps.setDouble(7, backLength);

                ps.executeUpdate();
            }

            response.sendRedirect(
                "customer-profile.jsp?measurementUpdated=1"
            );

        } catch(Exception e){

            e.printStackTrace();

            response.sendRedirect(
                "update-measurements.jsp?error=1"
            );

        } finally {

            try{
                if(rs!=null) rs.close();
                if(ps!=null) ps.close();
                if(con!=null) con.close();
            }catch(Exception ex){}
        }
    }
}