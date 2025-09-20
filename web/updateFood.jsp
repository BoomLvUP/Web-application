<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.math.BigDecimal" %>
<%@ page import="controller.DBConnection" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8" />
  <title>แก้ไขข้อมูลอาหาร</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <style>
    body{font-family:system-ui,"Noto Sans Thai",sans-serif;background:#f3f4f6;margin:0;padding:24px;color:#111827}
    .wrap{max-width:900px;margin:auto}
    h1{margin:0 0 16px}
    .card{background:#fff;border-radius:14px;padding:18px 18px 24px;box-shadow:0 4px 20px rgba(0,0,0,.08);margin-bottom:16px}
    table{width:100%;border-collapse:collapse}
    th,td{padding:10px 12px;border-bottom:1px solid #e5e7eb;text-align:left}
    th{background:#f9fafb}
    .actions{display:flex;gap:10px;flex-wrap:wrap;margin-top:14px}
    .btn{display:inline-block;text-decoration:none;padding:9px 14px;border-radius:10px;border:1px solid #d1d5db;background:#f9fafb;color:#111827;font-weight:600;transition:.15s}
    .btn:hover{opacity:.9}
    .btn-blue{background:#2563eb;border-color:#1d4ed8;color:#fff}
    .btn-red{background:#dc2626;border-color:#b91c1c;color:#fff}
    .btn-green{background:#16a34a;border-color:#16a34a;color:#fff}
    .grid{display:grid;grid-template-columns:160px 1fr;gap:10px 16px}
    .label{color:#6b7280;padding-top:8px}
    input[type=text], select{width:100%;padding:10px;border:1px solid #d1d5db;border-radius:10px}
    .muted{color:#6b7280;font-size:14px}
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
  <h1>✏️ แก้ไขข้อมูลอาหาร</h1>

  <%
    request.setCharacterEncoding("UTF-8");
    String action = request.getParameter("action");
    String idStr  = request.getParameter("id");

    // ✅ โหมด DELETE
    if ("delete".equalsIgnoreCase(action) && idStr != null && !idStr.isBlank()) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("DELETE FROM foods WHERE id=?")) {
            ps.setInt(1, Integer.parseInt(idStr));
            int rows = ps.executeUpdate();
  %>
      <div class="card">
        <h3><%= rows>0 ? "🗑️ ลบรายการเรียบร้อย" : "⚠️ ไม่พบรายการที่จะลบ" %></h3>
        <div class="actions">
          <a class="btn btn-blue" href="<%= request.getContextPath() %>/updateFood.jsp">กลับไปหน้ารายการ</a>
          <a class="btn" href="<%= request.getContextPath() %>/index.html">🏠 Home</a>
        </div>
      </div>
  <%
        } catch (Exception e) {
  %>
      <div class="card"><h3>❌ เกิดข้อผิดพลาด</h3><pre><%= e.getMessage() %></pre></div>
  <%
        }
    // ✅ โหมด SAVE (บันทึกการแก้ไข)
    } else if ("save".equalsIgnoreCase(action)) {
        String name     = request.getParameter("foodName");
        String type     = request.getParameter("foodType");
        String hotLevel = request.getParameter("hotLevel");
        String priceStr = request.getParameter("foodPrice");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(
               "UPDATE foods SET name=?, type=?, hot_level=?, price=? WHERE id=?")) {

            ps.setString(1, name);
            ps.setString(2, type);
            ps.setString(3, hotLevel);
            if (priceStr == null || priceStr.isBlank()) {
                ps.setNull(4, java.sql.Types.DECIMAL);
            } else {
                ps.setBigDecimal(4, new BigDecimal(priceStr));
            }
            ps.setInt(5, Integer.parseInt(request.getParameter("id")));
            int rows = ps.executeUpdate();
  %>
      <div class="card">
        <h3><%= rows > 0 ? "✅ บันทึกการแก้ไขเรียบร้อย" : "⚠️ ไม่พบบรรทัดที่จะแก้ไข" %></h3>
        <div class="actions">
          <a class="btn" href="<%= request.getContextPath() %>/index.html">🏠 Home</a>
          <a class="btn btn-blue" href="<%= request.getContextPath() %>/updateFood.jsp">กลับไปหน้ารายการ</a>
          <a class="btn btn-green" href="<%= request.getContextPath() %>/showAllFood.jsp">ดูทั้งหมด</a>
        </div>
      </div>
  <%
        } catch (Exception e) {
  %>
      <div class="card"><h3>❌ เกิดข้อผิดพลาด</h3><pre><%= e.getMessage() %></pre></div>
  <%
        }
    // ✅ โหมด EDIT FORM
    } else if (idStr != null && !idStr.isBlank()) {
        int id = Integer.parseInt(idStr);
        String name=null,type=null,hotLevel=null;
        String price=null;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(
               "SELECT id, name, type, hot_level, price FROM foods WHERE id=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    name     = rs.getString("name");
                    type     = rs.getString("type");
                    hotLevel = rs.getString("hot_level");
                    price    = rs.getString("price");
                }
            }
        } catch (Exception e) {
  %>
        <div class="card"><h3>❌ อ่านข้อมูลไม่สำเร็จ</h3><pre><%= e.getMessage() %></pre></div>
  <%
        }
        if (name == null) {
  %>
        <div class="card"><h3>ไม่พบข้อมูล</h3>
          <div class="actions">
            <a class="btn btn-blue" href="<%= request.getContextPath() %>/updateFood.jsp">กลับไปหน้ารายการ</a>
          </div>
        </div>
  <%
        } else {
  %>
      <div class="card">
        <h3>แก้ไข: <%= name %></h3>
        <form method="post" action="updateFood.jsp?action=save">
          <input type="hidden" name="id" value="<%= id %>" />
          <div class="grid">
            <div class="label">ชื่ออาหาร</div>
            <div><input type="text" name="foodName" value="<%= name %>" required /></div>

            <div class="label">ประเภท</div>
            <div>
              <select name="foodType">
                <option value="ต้ม"  <%= "ต้ม".equals(type) ? "selected":"" %>>ต้ม</option>
                <option value="ผัด"  <%= "ผัด".equals(type) ? "selected":"" %>>ผัด</option>
                <option value="ทอด"  <%= "ทอด".equals(type) ? "selected":"" %>>ทอด</option>
              </select>
            </div>

            <div class="label">รสเผ็ด</div>
            <div>
              <label><input type="radio" name="hotLevel" value="ไม่เผ็ด"  <%= "ไม่เผ็ด".equals(hotLevel) ? "checked":"" %>> ไม่เผ็ด</label>&nbsp;
              <label><input type="radio" name="hotLevel" value="เผ็ดน้อย" <%= "เผ็ดน้อย".equals(hotLevel)? "checked":"" %>> เผ็ดน้อย</label>&nbsp;
              <label><input type="radio" name="hotLevel" value="เผ็ดมาก"  <%= "เผ็ดมาก".equals(hotLevel) ? "checked":"" %>> เผ็ดมาก</label>
            </div>

            <div class="label">ราคา</div>
            <div><input type="text" name="foodPrice" value="<%= price!=null?price:"" %>" /></div>
          </div>

          <div class="actions" style="margin-top:16px">
            <button class="btn btn-green" type="submit">💾 บันทึกการแก้ไข</button>
            <a class="btn" href="<%= request.getContextPath() %>/updateFood.jsp">ยกเลิก</a>
            <a class="btn btn-red" href="#"
               onclick="return confirmDelete('updateFood.jsp?action=delete&id=<%= id %>');">🗑️ ลบรายการนี้</a>
          </div>
        </form>
      </div>
  <%
        }
    // ✅ โหมด LIST
    } else {
  %>
    <div class="card">
      <h3>รายการอาหาร</h3>
      <table>
        <thead>
          <tr><th>ชื่ออาหาร</th><th>ประเภท</th><th>รสเผ็ด</th><th>ราคา</th><th>จัดการ</th></tr>
        </thead>
        <tbody>
        <%
          try (Connection conn = DBConnection.getConnection();
               PreparedStatement ps = conn.prepareStatement("SELECT id,name,type,hot_level,price FROM foods ORDER BY id DESC");
               ResultSet rs = ps.executeQuery()) {
              while (rs.next()) {
                  int rid = rs.getInt("id");
        %>
            <tr>
              <td><%= rs.getString("name") %></td>
              <td><%= rs.getString("type") %></td>
              <td><%= rs.getString("hot_level") %></td>
              <td><%= rs.getString("price") != null ? rs.getString("price") : "-" %></td>
              <td class="actions">
                <a class="btn btn-blue" href="updateFood.jsp?id=<%= rid %>">แก้ไข</a>
                <a class="btn btn-red" href="#"
                   onclick="return confirmDelete('updateFood.jsp?action=delete&id=<%= rid %>');">ลบ</a>
              </td>
            </tr>
        <%
              }
          } catch (Exception e) {
        %>
            <tr><td colspan="5">อ่านข้อมูลไม่สำเร็จ: <%= e.getMessage() %></td></tr>
        <%
          }
        %>
        </tbody>
      </table>
      <div class="actions" style="margin-top:14px">
        <a class="btn" href="<%= request.getContextPath() %>/index.html">🏠 Home</a>
        <a class="btn btn-green" href="<%= request.getContextPath() %>/showAllFood.jsp">📋 ดูทั้งหมด</a>
      </div>
    </div>
  <%
    }
  %>
</div>
</body>
</html>
