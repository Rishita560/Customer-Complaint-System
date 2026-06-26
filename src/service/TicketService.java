package service;

import java.util.List;

import dao.TicketDAO;
import model.Ticket;

public class TicketService {

    private TicketDAO ticketDAO;

    public TicketService() {
        ticketDAO = new TicketDAO();
    }

    public boolean createTicket(Ticket ticket) {
        return ticketDAO.createTicket(ticket);
    }

    public List<Ticket> getTicketsByUserId(int userId) {
        return ticketDAO.getTicketsByUserId(userId);
    }

    public List<Ticket> getAllTickets() {
        return ticketDAO.getAllTickets();
    }

    public boolean updateTicketStatus(int ticketId, String status) {
        return ticketDAO.updateTicketStatus(ticketId, status);
    }

    public Ticket getTicketById(int ticketId) {
        return ticketDAO.getTicketById(ticketId);
    }

    public int getTicketCountByStatus(String status){
        return ticketDAO.getTicketCountByStatus(status);
    }
}