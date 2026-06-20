/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.mlms_system.controller;

import com.cv.model.CV;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/CVServlet")
public class CVServlet extends HttpServlet {

    // Task d: Handles the hardcoded Example CV feature (GET request)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("example".equals(action)) {
            // Hardcoded data strictly inside the controller (NOT from form)
            CV exampleCV = new CV(
                "Ahmad Fauzi", 
                "fauzi@email.com", 
                "+6012-3456789", 
                "Bachelor of Computer Science, UiTM", 
                "Software Engineer Intern at TechCorp (3 Months)", 
                "Java, Jakarta EE, Tailwind CSS, Git"
            );
            
            request.setAttribute("cvData", exampleCV);
            request.getRequestDispatcher("cv_template.jsp").forward(request, response);
        } else {
            response.sendRedirect("index.jsp");
        }
    }

    // Task b: Handles user form submission (POST request)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Capture user inputs
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String education = request.getParameter("education");
        String experience = request.getParameter("experience");
        String skills = request.getParameter("skills");

        // 2. Put data into Model
        CV userCV = new CV(name, email, phone, education, experience, skills);

        // 3. Forward flow to View Template
        request.setAttribute("cvData", userCV);
        request.getRequestDispatcher("cv_template.jsp").forward(request, response);
    }
}