<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 4/7/2026
  Time: 10:12 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<h2>Danh sách nhân viên</h2>
<table border="1">
    <tr>
        <th>ID</th>
        <th>Tên</th>
        <th>Phòng ban</th>
        <th>Lương</th>
        <th>Đánh giá</th>
    </tr>
    <c:forEach items="${employees}" var="emp" varStatus="st">

        <tr>

            <td>${st.count}</td>

            <td><c:out value="${emp.name}"/></td>

            <td>${emp.department}</td>

            <td>
                <fmt:formatNumber value="${emp.salary}" type="number"/>
            </td>
            <td>
                <c:choose>
                    <c:when test="${emp.salary >= 10000000}">
                        Mức lương cao
                    </c:when>
                    <c:otherwise>
                        Mức lương cơ bản
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>

    </c:forEach>

</table>


