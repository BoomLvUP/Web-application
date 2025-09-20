<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>เพิ่มอาหารสำเร็จ</title>
  <style>
    body {
      font-family: "Segoe UI","Noto Sans Thai",sans-serif;
      background:#f3f4f6;
      margin:0; padding:40px;
      color:#111827;
    }
    .card {
      max-width:720px; margin:auto;
      background:#fff; border-radius:14px; padding:24px;
      box-shadow:0 4px 20px rgba(0,0,0,.1);
    }
    h1 { margin-top:0; color:#16a34a; }
    .grid { display:grid; grid-template-columns:140px 1fr; gap:8px 16px; margin-bottom:20px; }
    .label { color:#6b7280; }
    .value { font-weight:600; }
    .actions { display:flex; gap:12px; flex-wrap:wrap; }
    .btn {
      text-decoration:none; padding:10px 18px; border-radius:10px;
      border:1px solid #d1d5db; font-weight:600; transition:.15s;
    }
    .btn:hover { opacity:.9; }
    .btn-home { background:#e5e7eb; color:#111827; }
    .btn-edit { background:#dc2626; border-color:#b91c1c; color:white; }
    .btn-view { background:#2563eb; border-color:#1d4ed8; color:white; }
  </style>
</head>
<body>
  <div class="card">
    <h1>✅ เพิ่มอาหารสำเร็จ</h1>

    <div class="grid">
      <div class="label">ชื่ออาหาร</div>
      <div class="value">${requestScope.foodName != null ? requestScope.foodName : param.foodName}</div>

      <div class="label">ประเภท</div>
      <div class="value">${requestScope.foodType != null ? requestScope.foodType : param.foodType}</div>

      <div class="label">ความเผ็ด</div>
      <div class="value">${requestScope.hotLevel != null ? requestScope.hotLevel : param.hotLevel}</div>

      <div class="label">ราคา</div>
      <div class="value">
        <%
          Object p = request.getAttribute("foodPrice");
          String price = p == null ? request.getParameter("foodPrice") : String.valueOf(p);
          out.print(price != null && !price.isEmpty() ? price + " บาท" : "-");
        %>
      </div>
    </div>

    <div class="actions">
      <!-- ปุ่มกลับหน้าแรก -->
      <a class="btn btn-home" href="<%= request.getContextPath() %>/index.html">🏠 Home</a>

      <!-- ปุ่มแก้ไขข้อมูล -->
      <a class="btn btn-edit" href="<%= request.getContextPath() %>/updateFood.jsp">✏️ แก้ไขข้อมูล</a>

      <!-- ปุ่มดูรายการทั้งหมด -->
      <a class="btn btn-view" href="<%= request.getContextPath() %>/showAllFood.jsp">📋 ดูทั้งหมด</a>
    </div>
  </div>
</body>
</html>
