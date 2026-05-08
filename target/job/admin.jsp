<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin | Job Portal</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <link rel="stylesheet" href="css/style.css">

  <style>
    /* Header */
    .admin-hero{
      background:
        linear-gradient(120deg, rgba(0,123,255,.92), rgba(40,53,147,.92)),
        url("img/j2.jpg") center/cover no-repeat;
      padding: 4.25rem 0 3rem;
      border-radius: 0 0 1.75rem 1.75rem;
      color: #fff;
      position: relative;
      overflow: hidden;
      margin-bottom: 1.75rem;
    }
    .admin-hero:after{
      content:"";
      position:absolute; inset:-2px;
      background: radial-gradient(circle at 20% 10%, rgba(255,255,255,.18), transparent 35%),
                  radial-gradient(circle at 80% 0%, rgba(255,255,255,.10), transparent 40%);
      pointer-events:none;
    }
    .admin-hero .container{ position: relative; z-index: 1; }

    /* Cards */
    .admin-card{
      border: 1px solid rgba(13,110,253,.10);
      border-radius: 1rem;
      background: #fff;
      transition: transform .18s ease, box-shadow .18s ease, border-color .18s ease;
      box-shadow: 0 10px 25px rgba(0,0,0,.04);
    }
    .admin-card:hover{
      transform: translateY(-6px);
      box-shadow: 0 18px 40px rgba(0,0,0,.08);
      border-color: rgba(13,110,253,.25);
    }
    .admin-icon{
      width: 52px; height: 52px;
      display:flex; align-items:center; justify-content:center;
      border-radius: 14px;
      background: rgba(13,110,253,.08);
      color: #0d6efd;
      font-size: 1.25rem;
    }
    .admin-icon.success{
      background: rgba(25,135,84,.10);
      color: #198754;
    }

    /* Buttons */
    .admin-btn{
      border-radius: 999px;
      padding: .75rem 1.25rem;
      font-weight: 700;
      letter-spacing: .2px;
    }

    /* Make navbar spacing nicer on this page */
    main { padding-bottom: 2.25rem; }
  </style>
</head>

<body class="d-flex flex-column min-vh-100 bg-light">
  <c:if test="${empty userobj or userobj.role ne 'admin'}">
    <c:redirect url="login.jsp"></c:redirect>
  </c:if>

  <jsp:include page="components/navbar.jsp"/>

  <main class="flex-shrink-0">
    <section class="admin-hero text-center shadow-sm">
      <div class="container">
        <div class="d-flex justify-content-center">
          <div class="admin-icon">
            <i class="fa-solid fa-user-shield"></i>
          </div>
        </div>
        <h1 class="display-6 fw-bold mt-3 mb-1">Admin Dashboard</h1>
        <p class="lead text-white-50 mb-0">Manage jobs, oversee postings, and keep the portal running smoothly.</p>
      </div>
    </section>

    <div class="container">
      <c:if test="${not empty succMsg}">
        <div class="alert alert-success alert-dismissible fade show mx-auto shadow-sm" style="max-width: 720px;" role="alert">
          <i class="fa fa-check-circle me-2"></i> ${succMsg}
          <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
          <c:remove var="succMsg"/>
        </div>
      </c:if>

      <div class="row justify-content-center g-4">
        <div class="col-12 col-md-6">
          <div class="admin-card h-100 p-4 p-md-5">
            <div class="d-flex align-items-center gap-3 mb-3">
              <div class="admin-icon">
                <i class="fa-solid fa-briefcase"></i>
              </div>
              <div>
                <h3 class="m-0 fw-bold">Manage Jobs</h3>
                <p class="text-muted m-0 mt-1">View, edit, and delete job postings.</p>
              </div>
            </div>

            <div class="d-flex justify-content-center mt-4">
              <a href="view_jobs.jsp" class="btn btn-outline-primary admin-btn shadow-sm">
                <i class="fa-solid fa-eye me-2"></i> View All Jobs
              </a>
            </div>
          </div>
        </div>

        <div class="col-12 col-md-6">
          <div class="admin-card h-100 p-4 p-md-5">
            <div class="d-flex align-items-center gap-3 mb-3">
              <div class="admin-icon success">
                <i class="fa-solid fa-plus-circle"></i>
              </div>
              <div>
                <h3 class="m-0 fw-bold">Post New Job</h3>
                <p class="text-muted m-0 mt-1">Create a new opportunity and publish it.</p>
              </div>
            </div>

            <div class="d-flex justify-content-center mt-4">
              <a href="add_job.jsp" class="btn btn-outline-success admin-btn shadow-sm">
                <i class="fa-solid fa-paper-plane me-2"></i> Add Job
              </a>
            </div>
          </div>
        </div>
      </div>

      <!-- Optional spacer / balance -->
      <div class="text-center mt-5">
        <span class="text-muted small">
          <i class="fa-solid fa-shield-halved me-2"></i>
          Admin access only
        </span>
      </div>
    </div>
  </main>

  <jsp:include page="components/footer.jsp"/>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
