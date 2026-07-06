package com.nexus.dashboard.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.nexus.common.constants.Constants;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = LoggerFactory.getLogger(DashboardServlet.class);

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        perform(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        perform(request, response);
    }
    private void perform(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        logger.info("Dashboard loaded.");
        logger.warn("...");
        System.out.println("ENTERED DASHBOARD SERVLET");
        String nextPage = Constants.DASHBOARD_PAGE;
        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}