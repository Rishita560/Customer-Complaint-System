package model;

public class Admin extends User {

    public Admin() {
        super();
    }

    public Admin(int userId, String name, String email, String password, String role) {
        super(userId, name, email, password, role);
    }
}