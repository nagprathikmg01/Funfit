package com.funfit.controller;

import com.funfit.dao.BatchDAO;
import com.funfit.dao.ParticipantDAO;
import com.funfit.model.Batch;
import com.funfit.model.Participant;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/participants", "/add-participant"})
public class ParticipantServlet extends HttpServlet {
    private ParticipantDAO participantDAO;
    private BatchDAO batchDAO;

    @Override
    public void init() {
        participantDAO = new ParticipantDAO();
        batchDAO = new BatchDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getServletPath();
        List<Batch> listBatches = batchDAO.getAllBatches();
        request.setAttribute("listBatches", listBatches);

        if ("/add-participant".equals(action)) {
            request.getRequestDispatcher("add-participant.jsp").forward(request, response);
        } else {
            List<Participant> listParticipants = participantDAO.getAllParticipants();
            request.setAttribute("listParticipants", listParticipants);
            request.getRequestDispatcher("list-participants.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        int bid = Integer.parseInt(request.getParameter("bid"));

        Participant newParticipant = new Participant(0, name, phone, email, bid);
        participantDAO.addParticipant(newParticipant);

        // Redirect to GET method to reload the list
        response.sendRedirect("participants");
    }
}
