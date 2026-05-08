<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<!-- ... Modernized index.jsp -->
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Job Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
    <style>
        .hero-section {
            background: linear-gradient(rgba(0, 123, 255, 0.85), rgba(0, 86, 179, 0.85)), url("img/j1.jpg") no-repeat center center;
            background-size: cover;
            min-height: 75vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            text-align: center;
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">
    <jsp:include page="components/navbar.jsp" />
    <main class="flex-shrink-0">
        <div class="hero-section">
            <div class="container px-4">
                <i class="fa fa-briefcase fa-4x mb-4 opacity-75"></i>
                <h1 class="display-4 fw-bold mb-3 shadow-sm">Find Your Dream Job</h1>
                <p class="lead mb-5 fs-4 fw-light text-light">Explore thousands of job opportunities and take your career to the next level.</p>
                <a href="view_jobs.jsp" class="btn btn-light btn-lg px-5 py-3 text-primary-custom fw-bold rounded-pill shadow">Browse Jobs Now <i class="fa fa-arrow-right ms-2"></i></a>
            </div>
        </div>
    </main>
    <jsp:include page="components/footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>