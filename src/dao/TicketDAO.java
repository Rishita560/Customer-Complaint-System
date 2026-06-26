package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Ticket;
import util.DBConnection;

public class TicketDAO {

    public boolean createTicket(Ticket ticket) {

        boolean status = false;

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement pst = con.prepareStatement(
                "INSERT INTO tickets(user_id, category, subject, description, priority, status, created_at) VALUES (?, ?, ?, ?, ?, ?, NOW())"
            )
        ) {

            pst.setInt(1, ticket.getUserId());
            pst.setString(2, ticket.getCategory());
            pst.setString(3, ticket.getSubject());
            pst.setString(4, ticket.getDescription());
            pst.setString(5, ticket.getPriority());
            pst.setString(6, ticket.getStatus());

            int rows = pst.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public List<Ticket> getTicketsByUserId(int userId) {

        List<Ticket> ticketList = new ArrayList<>();

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement pst = con.prepareStatement(
                "SELECT * FROM tickets WHERE user_id = ? ORDER BY created_at DESC"
            )
        ) {

            pst.setInt(1, userId);

            try (ResultSet rs = pst.executeQuery()) {

                while (rs.next()) {

                    Ticket ticket = new Ticket();

                    ticket.setTicketId(rs.getInt("ticket_id"));
                    ticket.setUserId(rs.getInt("user_id"));
                    ticket.setCategory(rs.getString("category"));
                    ticket.setSubject(rs.getString("subject"));
                    ticket.setDescription(rs.getString("description"));
                    ticket.setPriority(rs.getString("priority"));
                    ticket.setStatus(rs.getString("status"));
                    ticket.setCreatedAt(rs.getTimestamp("created_at"));

                    ticketList.add(ticket);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return ticketList;
    }

    public List<Ticket> getAllTickets() {

        List<Ticket> ticketList = new ArrayList<>();

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement pst = con.prepareStatement(
                "SELECT * FROM tickets ORDER BY created_at DESC"
            );
            ResultSet rs = pst.executeQuery()
        ) {

            while (rs.next()) {

                Ticket ticket = new Ticket();

                ticket.setTicketId(rs.getInt("ticket_id"));
                ticket.setUserId(rs.getInt("user_id"));
                ticket.setCategory(rs.getString("category"));
                ticket.setSubject(rs.getString("subject"));
                ticket.setDescription(rs.getString("description"));
                ticket.setPriority(rs.getString("priority"));
                ticket.setStatus(rs.getString("status"));
                ticket.setCreatedAt(rs.getTimestamp("created_at"));

                ticketList.add(ticket);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return ticketList;
    }

    public boolean updateTicketStatus(int ticketId, String status) {

        boolean updated = false;

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement pst = con.prepareStatement(
                "UPDATE tickets SET status = ? WHERE ticket_id = ?"
            )
        ) {

            pst.setString(1, status);
            pst.setInt(2, ticketId);

            int rows = pst.executeUpdate();

            if (rows > 0) {
                updated = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return updated;
    }

    public Ticket getTicketById(int ticketId) {

        Ticket ticket = null;

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement pst = con.prepareStatement(
                "SELECT * FROM tickets WHERE ticket_id = ?"
            )
        ) {

            pst.setInt(1, ticketId);

            try (ResultSet rs = pst.executeQuery()) {

                if (rs.next()) {

                    ticket = new Ticket();

                    ticket.setTicketId(rs.getInt("ticket_id"));
                    ticket.setUserId(rs.getInt("user_id"));
                    ticket.setCategory(rs.getString("category"));
                    ticket.setSubject(rs.getString("subject"));
                    ticket.setDescription(rs.getString("description"));
                    ticket.setPriority(rs.getString("priority"));
                    ticket.setStatus(rs.getString("status"));
                    ticket.setCreatedAt(rs.getTimestamp("created_at"));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return ticket;
    }

    public int getTicketCountByStatus(String status){

    int count = 0;

    try(
        Connection con = DBConnection.getConnection();
        PreparedStatement pst =
            con.prepareStatement(
            "SELECT COUNT(*) FROM tickets WHERE status=?")
    ){

        pst.setString(1,status);

        ResultSet rs = pst.executeQuery();

        if(rs.next()){
            count = rs.getInt(1);
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return count;
}
}