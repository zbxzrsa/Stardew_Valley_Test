package com.stardewvalley.repository;

import com.stardewvalley.model.UserBinding;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Objects;

@Repository
public class UserBindingDAO {

    private static final Logger log = LoggerFactory.getLogger(UserBindingDAO.class);
    private final JdbcTemplate jdbc;

    public UserBindingDAO(DataSource ds) { this.jdbc = new JdbcTemplate(Objects.requireNonNull(ds)); }

    public Integer insert(UserBinding b) {
        String sql = "INSERT INTO user_bindings (user_id, steam_id, save_name, created_at, updated_at, deleted) VALUES (?,?,?,?,?,false)";
        try {
            return jdbc.update(sql, b.getUserId(), b.getSteamId(), b.getSaveName(),
                    Timestamp.valueOf(b.getCreatedAt()), Timestamp.valueOf(b.getUpdatedAt()));
        } catch (Exception e) {
            log.error("插入绑定失败 userId={} steamId={}", b.getUserId(), b.getSteamId(), e);
            return null;
        }
    }

    public List<UserBinding> findByUserId(Integer userId) {
        String sql = "SELECT * FROM user_bindings WHERE user_id=? AND deleted=false ORDER BY updated_at DESC";
        return jdbc.query(sql, (rs, rn) -> map(rs), userId);
    }

    private UserBinding map(ResultSet rs) throws SQLException {
        UserBinding b = new UserBinding();
        b.setId(rs.getInt("id"));
        b.setUserId(rs.getInt("user_id"));
        b.setSteamId(rs.getString("steam_id"));
        b.setSaveName(rs.getString("save_name"));
        Timestamp c = rs.getTimestamp("created_at");
        Timestamp u = rs.getTimestamp("updated_at");
        b.setCreatedAt(c != null ? c.toLocalDateTime() : LocalDateTime.now());
        b.setUpdatedAt(u != null ? u.toLocalDateTime() : LocalDateTime.now());
        return b;
    }
}
