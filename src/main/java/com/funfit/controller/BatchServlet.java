package com.funfit.controller;

import com.funfit.dao.BatchDAO;
import com.funfit.model.Batch;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/batches")
public class BatchServlet extends HttpServlet {
    private BatchDAO batchDAO;

    @Override
    public void init() {
        batchDAO = new BatchDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<Batch> listBatches = batchDAO.getAllBatches();
        request.setAttribute("listBatches", listBatches);
        request.getRequestDispatcher("list-batches.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String time = request.getParameter("time");

        Batch newBatch = new Batch(0, name, time);
        batchDAO.addBatch(newBatch);

        // Redirect to GET method to reload the list
        response.sendRedirect("batches");
    }
}
