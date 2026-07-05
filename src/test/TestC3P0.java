package test;

import dao.C3p0Utils;

import java.sql.SQLException;

public class TestC3P0 {

    public static void main(String[] args) throws SQLException {

        System.out.println(C3p0Utils.getConnection());

    }

}
