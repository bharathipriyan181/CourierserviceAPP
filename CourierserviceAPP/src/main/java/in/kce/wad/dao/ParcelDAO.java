package in.kce.wad.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import in.kce.wad.model.Parcel;
import in.kce.wad.util.DBUtil;

public class ParcelDAO {

    public boolean insertParcel(Parcel parcel) {

        String sql = "INSERT INTO parcels "
                   + "(sender_name, destination, weight, price) "
                   + "VALUES (?, ?, ?, ?)";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, parcel.getSenderName());
            ps.setString(2, parcel.getDestination());
            ps.setDouble(3, parcel.getWeight());
            ps.setDouble(4, parcel.getPrice());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Parcel> getAllParcels() {

        List<Parcel> parcels = new ArrayList<>();

        String sql = "SELECT * FROM parcels";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Parcel parcel = new Parcel();

                parcel.setId(rs.getInt("id"));
                parcel.setSenderName(rs.getString("sender_name"));
                parcel.setDestination(rs.getString("destination"));
                parcel.setWeight(rs.getDouble("weight"));
                parcel.setPrice(rs.getDouble("price"));

                parcels.add(parcel);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return parcels;
    }
}