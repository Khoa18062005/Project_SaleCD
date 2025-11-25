package Controller;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Hiển thị trang cart
        String url = "/cart.jsp";
        getServletContext().getRequestDispatcher(url).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            cart.setItems(new ArrayList<LineItem>());
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");
        String productCode = request.getParameter("productCode");
        String quantityStr = request.getParameter("quantity");

        if (action == null) {
            action = "add"; // default for add to cart
        }

        if ("add".equals(action)) {
            Product product = ProductDB.getProduct(productCode);
            if (product != null) {
                boolean found = false;
                for (LineItem item : cart.getItems()) {
                    if (item.getProduct().getCode().equals(productCode)) {
                        item.setQuantity(item.getQuantity() + 1);
                        found = true;
                        break;
                    }
                }
                if (!found) {
                    LineItem newItem = new LineItem(product, 1);
                    cart.getItems().add(newItem);
                }
            }
        } else if ("update".equals(action)) {
            int quantity = 0;
            try {
                quantity = Integer.parseInt(quantityStr);
            } catch (NumberFormatException e) {
                quantity = 1; // default if invalid
            }
            if (quantity <= 0) {
                removeItem(cart, productCode);
            } else {
                for (LineItem item : cart.getItems()) {
                    if (item.getProduct().getCode().equals(productCode)) {
                        item.setQuantity(quantity);
                        break;
                    }
                }
            }
        } else if ("remove".equals(action)) {
            removeItem(cart, productCode);
        }

        // Lưu lại cart vào session
        session.setAttribute("cart", cart);

        // Redirect về trang cart
        response.sendRedirect(request.getContextPath() + "/cart");
    }

    private void removeItem(Cart cart, String productCode) {
        Iterator<LineItem> iterator = cart.getItems().iterator();
        while (iterator.hasNext()) {
            LineItem item = iterator.next();
            if (item.getProduct().getCode().equals(productCode)) {
                iterator.remove();
                break;
            }
        }
    }
}