<%-- WebContent/index.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>CD list</title>

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Your custom CSS -->
    <link rel="stylesheet" href="./style/main.css">
</head>

<body class="bg-gray-100 py-10 flex flex-col items-center">

<h1 class="text-4xl font-bold text-gray-800 mb-8">CD List</h1>

<table class="w-full max-w-3xl bg-white shadow-lg rounded-lg overflow-hidden">
    <tr class="bg-gray-800 text-white text-left">
        <th class="py-3 px-4">Description</th>
        <th class="py-3 px-4">Price</th>
        <th class="py-3 px-4"></th>
    </tr>

    <tr class="border-b hover:bg-gray-50">
        <td class="py-3 px-4">86 (the band) - True Life Songs and Pictures</td>
        <td class="py-3 px-4">$14.95</td>
        <td class="py-3 px-4">
            <form action="cart" method="post">
                <input type="hidden" name="productCode" value="8601">
                <input type="submit" value="Add To Cart"
                       class="bg-blue-600 text-white px-3 py-1 rounded-md hover:bg-blue-700 cursor-pointer">
            </form>
        </td>
    </tr>

    <tr class="border-b hover:bg-gray-50">
        <td class="py-3 px-4">Paddlefoot - The first CD</td>
        <td class="py-3 px-4">$12.95</td>
        <td class="py-3 px-4">
            <form action="cart" method="post">
                <input type="hidden" name="productCode" value="pf01">
                <input type="submit" value="Add To Cart"
                       class="bg-blue-600 text-white px-3 py-1 rounded-md hover:bg-blue-700 cursor-pointer">
            </form>
        </td>
    </tr>

    <tr class="border-b hover:bg-gray-50">
        <td class="py-3 px-4">Paddlefoot - The second CD</td>
        <td class="py-3 px-4">$14.95</td>
        <td class="py-3 px-4">
            <form action="cart" method="post">
                <input type="hidden" name="productCode" value="pf02">
                <input type="submit" value="Add To Cart"
                       class="bg-blue-600 text-white px-3 py-1 rounded-md hover:bg-blue-700 cursor-pointer">
            </form>
        </td>
    </tr>

    <tr class="hover:bg-gray-50">
        <td class="py-3 px-4">Joe Rut - Genuine Wood Grained Finish</td>
        <td class="py-3 px-4">$14.95</td>
        <td class="py-3 px-4">
            <form action="cart" method="post">
                <input type="hidden" name="productCode" value="jr01">
                <input type="submit" value="Add To Cart"
                       class="bg-blue-600 text-white px-3 py-1 rounded-md hover:bg-blue-700 cursor-pointer">
            </form>
        </td>
    </tr>
</table>

<p class="mt-6">
    <a href="cart" class="text-blue-600 underline hover:text-blue-800">View Cart</a>
</p>

</body>
</html>
