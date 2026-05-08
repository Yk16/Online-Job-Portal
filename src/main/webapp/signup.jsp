<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register | Job Portal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">
    <jsp:include page="components/navbar.jsp" />

    <main class="container flex-shrink-0 d-flex align-items-center justify-content-center flex-grow-1 py-5">
        <div class="card w-100 m-auto mt-2 mb-2 p-md-3" style="max-width: 500px; border: none; border-radius: 10px; box-shadow: 0 4px 10px rgba(0,0,0,0.04);">
            <div class="card-body p-4">
                <div class="text-center mb-4">
                    <div class="bg-primary bg-opacity-10 rounded-circle d-inline-flex p-3 mb-3">
                        <i class="fa fa-user-plus fa-2x text-primary-custom"></i>
                    </div>
                    <h4 class="fw-bold text-dark">Create an Account</h4>
                    <p class="text-muted small">Join us and find your dream job today.</p>
                </div>
                
                <c:if test="${not empty succMsg}">
                    <div class="alert alert-success alert-dismissible fade show text-center" role="alert">
                        ${succMsg}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <c:remove var="succMsg" />
                </c:if>

                <form action="add_user" method="post">
                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <input type="text" name="name" class="form-control" placeholder="John Doe" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Qualification</label>
                        <input type="text" name="qua" class="form-control" placeholder="E.g., B.Tech in CSE" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" class="form-control" placeholder="name@example.com" required>
                    </div>
                    <div class="mb-4">
                        <label class="form-label">Password</label>
                        <input type="password" name="ps" class="form-control" placeholder="Create a password" required>
                    </div>
                    
                    <button type="submit" class="btn btn-primary w-100 py-2 fs-5">Register Account</button>
                    
                    <div class="text-center mt-4">
                        <p class="text-muted small">Already have an account? <a href="login.jsp" class="text-decoration-none fw-bold text-primary-custom">Login here</a></p>
                    </div>
                </form>
            </div>
        </div>
    </main>

    <jsp:include page="components/footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>