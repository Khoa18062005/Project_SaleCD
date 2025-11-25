<%-- cart.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Cart</title>

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Custom CSS -->
    <link rel="stylesheet" href="./style/main.css">
</head>

<body class="bg-gray-100 min-h-screen flex flex-col items-center py-10">

<h1 class="text-4xl font-bold text-gray-800 mb-8">Your Cart</h1>

<c:choose>
    <c:when test="${empty cart.items}">
        <p class="text-gray-600 text-lg">Your cart is empty.</p>
    </c:when>

    <c:otherwise>

        <table class="w-full max-w-4xl bg-white shadow-lg rounded-lg overflow-hidden">
            <tr class="bg-gray-800 text-white">
                <th class="py-3 px-4 text-left">Quantity</th>
                <th class="py-3 px-4 text-left">Description</th>
                <th class="py-3 px-4 text-left">Price</th>
                <th class="py-3 px-4 text-left">Amount</th>
                <th class="py-3 px-4"></th>
            </tr>

            <c:forEach var="item" items="${cart.items}">
                <tr class="border-b hover:bg-gray-50">
                    <td class="py-3 px-4">
                        <form action="cart" method="post" class="flex items-center gap-2">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="productCode" value="${item.product.code}">

                            <input type="text" name="quantity" value="${item.quantity}"
                                   class="w-16 border border-gray-300 rounded-md px-2 py-1">

                            <input type="submit" value="Update"
                                   class="bg-blue-600 text-white px-3 py-1 rounded-md hover:bg-blue-700 cursor-pointer">
                        </form>
                    </td>

                    <td class="py-3 px-4">${item.product.description}</td>

                    <td class="py-3 px-4">
                        <fmt:formatNumber value="${item.product.price}" type="currency"/>
                    </td>

                    <td class="py-3 px-4">
                        <fmt:formatNumber value="${item.total}" type="currency"/>
                    </td>

                    <td class="py-3 px-4">
                        <form action="cart" method="post">
                            <input type="hidden" name="action" value="remove">
                            <input type="hidden" name="productCode" value="${item.product.code}">
                            <input type="submit" value="Remove"
                                   class="bg-red-600 text-white px-3 py-1 rounded-md hover:bg-red-700 cursor-pointer">
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>

        <p class="text-gray-600 mt-4">
            To change the quantity, enter the new quantity and click Update.
        </p>

        <div class="flex gap-4 mt-6">
            <form action="index.jsp" method="get">
                <input type="submit" value="Continue Shopping"
                       class="bg-gray-700 text-white px-4 py-2 rounded-md hover:bg-gray-800 cursor-pointer">
            </form>

            <form action="checkout" method="get">
                <input type="submit" value="Checkout"
                       class="bg-green-600 text-white px-4 py-2 rounded-md hover:bg-green-700 cursor-pointer">
            </form>
        </div>

    </c:otherwise>
</c:choose>

<p class="mt-6">
    <a href="index.jsp" class="text-blue-600 underline hover:text-blue-800">Continue Shopping</a>
</p>

</body>
</html>
