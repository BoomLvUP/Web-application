<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="controller.DBConnection" %> <%-- ถ้า DBConnection ไม่มี package ให้ลบบรรทัดนี้ แล้วใช้ import DBConnection หรือไม่ต้อง import --%>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>รายการอาหารทั้งหมด</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <style>
    body{font-family:system-ui,"Noto Sans Thai",sans-serif;background:#f3f4f6;margin:0;padding:24px;color:#111827}
    .wrap{max-width:960px;margin:auto}
    .card{background:#fff;border-radius:14px;padding:18px 18px 24px;box-shadow:0 4px 20px rgba(0,0,0,.08)}
    h1{margin:0 0 16px}
    table{width:100%;border-collapse:collapse;margin-top:10px}
    th,td{padding:10px 12px;border-bottom:1px solid #e5e7eb;text-align:left}
    th{background:#f9fafb}
    .actions{display:flex;gap:10px;flex-wrap:wrap;margin-top:16px}
    .btn{display:inline-block;text-decoration:none;padding:9px 14px;border-radius:10px;border:1px solid #d1d5db;background:#f9fafb;color:#111827;font-weight:600;transition:.15s}
    .btn:hover{opacity:.9}
    .btn-blue{background:#2563eb;border-color:#1d4ed8;color:#fff}
    .btn-red{background:#dc2626;border-color:#b91c1c;color:#fff}
    .btn-green{background:#16a34a;border-color:#16a34a;color:#fff}
  </style>
  <script>
    function confirmDelete(url){
      if(confirm('คุณแน่ใจหรือไม่ว่าจะลบรายการนี้? การกระทำนี้ย้อนกลับไม่ได้')) {
        window.location.href = url;
      }
      return false;
    }
  </script>
</head>
<body>
<div class="wrap">
  <div class="card">
    <h1>📋 รายการอาหารทั้งหมด</h1>

    <table>
      <thead>
        <tr>
          <!-- ไม่แสดงคอลัมน์ ID -->
          <th>ชื่ออาหาร</th>
          <th>ประเภท</th>
          <th>รสเผ็ด</th>
          <th>ราคา</th>
          <th>จัดการ</th>
        </tr>
      </thead>
      <tbody>
      <%
        request.setCharacterEncoding("UTF-8");
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(
               "SELECT id, name, type, hot_level, price FROM foods ORDER BY id DESC");
             ResultSet rs = ps.executeQuery()) {

          while (rs.next()) {
            int rid = rs.getInt("id"); // ใช้เบื้องหลังเท่านั้น ไม่แสดงให้ผู้ใช้เห็น
      %>
        <tr>
          <td><%= rs.getString("name") %></td>
          <td><%= rs.getString("type") %></td>
          <td><%= rs.getString("hot_level") %></td>
          <td><%= rs.getString("price") != null ? rs.getString("price") : "-" %></td>
          <td>
            <a class="btn btn-blue" href="updateFood.jsp?id=<%= rid %>">แก้ไข</a>
            <a class="btn btn-red" href="#"
               onclick="return confirmDelete('updateFood.jsp?action=delete&id=<%= rid %>');">ลบ</a>
          </td>
        </tr>
      <%
          }
        } catch (Exception e) {
      %>
        <tr><td colspan="5">❌ Error: <%= e.getMessage() %></td></tr>
      <%
        }
      %>
      </tbody>
    </table>

    <div class="actions">
      <a class="btn" href="<%= request.getContextPath() %>/index.html">🏠 Home</a>
      <a class="btn btn-green" href="<%= request.getContextPath() %>/updateFood.jsp">✏️ จัดการ/แก้ไขข้อมูล</a>
    </div>
  </div>
</div>
</body>
</html>
