<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit Profile page</title>
<%@include file="all_component/all_css.jsp"%>

</head>
<body class="bg-light d-flex flex-column min-vh-100">
    <c:if test="${empty userobj}">
        <c:redirect url="login.jsp" />
    </c:if>
    <%@include file="components/navbar.jsp"%>

    <main class="container py-5 flex-shrink-0">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-5">
                <div class="card border-0 shadow-sm rounded-4">
                    <div class="card-body p-4 p-md-5">
                        <div class="text-center mb-4">
                            <div class="bg-primary bg-opacity-10 rounded-circle d-inline-flex p-3 mb-3">
                                <i class="fa fa-user-edit fa-2x text-primary"></i>
                            </div>
                            <h4 class="fw-bold text-dark">
                                <c:choose>
                                    <c:when test="${userobj.role eq 'admin'}">Edit Admin Profile</c:when>
                                    <c:otherwise>Edit Profile</c:otherwise>
                                </c:choose>
                            </h4>
                            <p class="text-muted small">Keep your account information up to date.</p>
                        </div>

                        <form action="update_profile" method="post">
                            <input type="hidden" name="id" value="${userobj.id}">

                            <div class="mb-3">
                                <label class="form-label fw-bold">Full Name</label>
                                <input type="text" required class="form-control shadow-none" name="name" value="${userobj.name}">
                            </div>

                            <c:if test="${userobj.role ne 'admin'}">
                                <div class="mb-3">
                                    <label class="form-label fw-bold">Qualification</label>
                                    <input type="text" required class="form-control shadow-none" name="qua" value="${userobj.qualification}">
                                </div>
                            </c:if>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Email Address</label>
                                <input type="email" required class="form-control shadow-none" name="email" value="${userobj.email}">
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-bold">Password</label>
                                <input required type="password" class="form-control shadow-none" name="ps" value="${userobj.password}">
                            </div>

                            <button type="submit" class="btn btn-primary w-100 py-2 fw-bold shadow-sm rounded-pill">Update Profile</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <jsp:include page="components/footer.jsp"/>
</body>

</html>
