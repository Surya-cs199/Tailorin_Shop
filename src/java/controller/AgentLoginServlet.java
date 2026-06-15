package customer;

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

public class AgentLoginServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            ps = con.prepareStatement(
                "SELECT * FROM agents WHERE email=? AND password=?"
            );

            ps.setString(1, email);
            ps.setString(2, password);

            rs = ps.executeQuery();

            if(rs.next()){

                HttpSession session =
                        request.getSession();

                session.setAttribute(
                        "agentId",
                        rs.getInt("agent_id"));

                session.setAttribute(
                        "agentName",
                        rs.getString("full_name"));

                session.setAttribute(
                        "agentEmail",
                        rs.getString("email"));

                response.sendRedirect(
                        "agent.jsp");

            }else{

                response.sendRedirect(
                        "agent-login.jsp?error=1");
            }

        } catch(Exception e){

            e.printStackTrace();

            response.sendRedirect(
                    "agent-login.jsp?error=1");

        } finally {

            try{
                if(rs!=null) rs.close();
                if(ps!=null) ps.close();
                if(con!=null) con.close();
            }catch(Exception ex){}
        }
    }
}