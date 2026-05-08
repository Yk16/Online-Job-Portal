<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>

<nav class="navbar navbar-expand-lg navbar-light bg-white sticky-top py-3">
  <div class="container">
    <c:choose>
        <c:when test="${not empty userobj and userobj.role eq 'admin'}">
            <a class="navbar-brand text-primary-custom" href="admin.jsp">
        </c:when>
        <c:when test="${not empty userobj and userobj.role eq 'user'}">
            <a class="navbar-brand text-primary-custom" href="home.jsp">
        </c:when>
        <c:otherwise>
            <a class="navbar-brand text-primary-custom" href="index.jsp">
        </c:otherwise>
    </c:choose>
      <i class="fa-solid fa-briefcase me-2"></i>Job Portal
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto align-items-center">
        <li class="nav-item">
            <c:choose>
                <c:when test="${not empty userobj and userobj.role eq 'admin'}">
                    <a class="nav-link active fw-medium" href="admin.jsp">Home</a>
                </c:when>
                <c:when test="${not empty userobj and userobj.role eq 'user'}">
                    <a class="nav-link active fw-medium" href="home.jsp">Home</a>
                </c:when>
                <c:otherwise>
                    <a class="nav-link active fw-medium" href="index.jsp">Home</a>
                </c:otherwise>
            </c:choose>
        </li>
        <li class="nav-item">
          <a class="nav-link fw-medium" href="view_jobs.jsp">View Jobs</a>
        </li>
        
        <c:choose>
            <c:when test="${not empty userobj}">
                <c:if test="${userobj.role eq 'admin'}">
                    <li class="nav-item">
                      <a class="nav-link fw-medium" href="add_job.jsp">Add Job</a>
                    </li>
                </c:if>
                <li class="nav-item ms-lg-3">
                  <a class="nav-link text-primary-custom fw-bold" href="#" data-bs-toggle="modal" data-bs-target="#profileModal">
                    <i class="fa fa-user me-1"></i> 
                    <c:choose>
                        <c:when test="${userobj.role eq 'admin'}">Admin</c:when>
                        <c:otherwise>${userobj.name}</c:otherwise>
                    </c:choose>
                  </a>
                </li>
                <li class="nav-item">
                  <a class="nav-link btn btn-outline-danger btn-sm text-danger ms-2 px-3 py-1 fw-medium mt-2 mt-lg-0" href="logout">Logout</a>
                </li>
            </c:when>
            <c:otherwise>
                <li class="nav-item ms-lg-3">
                  <a class="nav-link fw-medium" href="login.jsp">Login</a>
                </li>
                <li class="nav-item text-center">
                  <a class="nav-link btn btn-primary text-white ms-lg-2 px-4 py-2 rounded-pill shadow-sm mt-2 mt-lg-0" href="signup.jsp">Register</a>
                </li>
            </c:otherwise>
        </c:choose>
      </ul>
    </div>
  </div>
</nav>
<!-- User Profile Modal -->
<c:if test="${not empty userobj}">
<div class="modal fade" id="profileModal" tabindex="-1" aria-labelledby="profileModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-0 shadow-lg">
      <div class="modal-header text-white" style="background-color: #007bff;">
        <h5 class="modal-title" id="profileModalLabel"><i class="fa fa-user-circle me-2"></i>User Profile</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body p-4">
        <div class="text-center mb-4">
          <i class="fa fa-user-circle fa-5x text-primary-custom mb-3"></i>
          <h4 class="fw-bold mb-0">
              <c:choose>
                  <c:when test="${userobj.role eq 'admin'}">Administrator</c:when>
                  <c:otherwise>${userobj.name}</c:otherwise>
              </c:choose>
          </h4>
          <p class="text-muted">${userobj.role}</p>
        </div>
        <table class="table table-borderless mt-3">
          <tbody>
            <tr>
              <th scope="row" class="text-muted"><i class="fa fa-envelope me-2"></i>Email</th>
              <td class="fw-medium">
                  <c:choose>
                      <c:when test="${userobj.role eq 'admin'}">admin@gmail.com</c:when>
                      <c:otherwise>${userobj.email}</c:otherwise>
                  </c:choose>
              </td>
            </tr>
            <tr>
              <th scope="row" class="text-muted"><i class="fa fa-graduation-cap me-2"></i>Qualification</th>
              <td class="fw-medium">
                  <c:choose>
                      <c:when test="${userobj.role eq 'admin'}">System Administrator</c:when>
                      <c:otherwise>${userobj.qualification}</c:otherwise>
                  </c:choose>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
      <div class="modal-footer bg-light">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        <a href="edit_profile.jsp" class="btn btn-primary px-4">Edit Profile</a>
      </div>
    </div>
  </div>
</div>
</c:if>

