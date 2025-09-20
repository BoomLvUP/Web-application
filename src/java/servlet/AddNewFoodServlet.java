package servlet; 
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import model.Food;
import controller.DBConnection;


@WebServlet("/AddNewFoodServlet")

public class AddNewFoodServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // รับค่าจากฟอร์ม
        String name = request.getParameter("foodName");
        String type = request.getParameter("foodType");
        String[] nutrients = request.getParameterValues("nutrient");
        String hotLevel = request.getParameter("hotLevel");
        int price = Integer.parseInt(request.getParameter("foodPrice"));

        // รวม nutrient เป็นข้อความ
        String nutrientText = "";
        if (nutrients != null) {
            for (String n : nutrients) {
                nutrientText += n + " ";
            }
        } else {
            nutrientText = "ไม่มี";
        }

       

            String sql = "INSERT INTO foods(name, type, hot_level, nutrient, price) VALUES (?,?,?,?,?)";
            try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, request.getParameter("foodName"));
            ps.setString(2, request.getParameter("foodType"));
            ps.setString(3, request.getParameter("hotLevel"));
            ps.setString(4, request.getParameter("nutrient"));  // ใหม่
            ps.setBigDecimal(5, new java.math.BigDecimal(request.getParameter("foodPrice")));
            ps.executeUpdate();
                    conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("เกิดข้อผิดพลาดในการบันทึกข้อมูล: " + e.getMessage());
            return;
        }

        // สร้าง food object
        Food food = new Food();
        food.setName(name);
        food.setType(type);
        food.setNutrient(nutrientText.trim());
        food.setHotLevel(hotLevel);
        food.setPrice(price);

        // เก็บไว้ใน session
        HttpSession session = request.getSession();
        session.setAttribute("food", food);

        // ส่งไป JSP
        RequestDispatcher rd = request.getRequestDispatcher("addNewFoodSuccess.jsp");
        rd.forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED, "GET not supported.");
    }
}