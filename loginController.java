package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import DAO.userDAO;
import model.User;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/login")
public class loginController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private userDAO userDAO;

    public loginController() {
        super();
        userDAO = new userDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        User user = new User();
        user.setUsername(request.getParameter("username"));
        user.setPassword(request.getParameter("password"));
        String username = request.getParameter("username");

        boolean isValidUser = userDAO.validateUser(user);
        boolean isValidAdmin = userDAO.validateAdmin(user);

        if (isValidUser) {
            HttpSession session = request.getSession();
            session.setAttribute("username", username);

            response.sendRedirect("index.jsp");
        } else if (isValidAdmin) {
            HttpSession session = request.getSession();
            session.setAttribute("username", username);

            response.sendRedirect("Dashboard.jsp");
        } else {
            out.println("<script type=\"text/javascript\">");
            out.println("alert('Invalid username or password. Please try again.');");
            out.println("window.location.href = 'login.jsp';");
            out.println("</script>");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
