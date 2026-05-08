<%@page import="com.entity.Jobs" %>
<%@page import="java.util.*" %>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.JobDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>   

<%
    String idParam = request.getParameter("id");
    Jobs j = null;
    if(idParam != null) {
        int id = Integer.parseInt(idParam);
        JobDAO dao = new JobDAO(DBConnect.getConn());
        j = dao.getJobsById(id);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Job Details | <%= (j != null) ? j.getTitle() : "Not Found" %></title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="d-flex flex-column min-vh-100 bg-light">

    <c:if test="${empty userobj}">
        <c:redirect url="login.jsp" />
    </c:if>

    <jsp:include page="components/navbar.jsp" />

    <main class="container py-5 flex-shrink-0">
        
        <div class="row justify-content-center">
            <div class="col-lg-8">
                
                <c:if test="${not empty param.msg}">
                    <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
                        <i class="fa fa-check-circle me-2"></i> ${param.msg}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <nav aria-label="breadcrumb" class="mb-4">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="home.jsp" class="text-decoration-none">Home</a></li>
                        <li class="breadcrumb-item"><a href="view_jobs.jsp" class="text-decoration-none">Jobs</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Job Details</li>
                    </ol>
                </nav>

                <% if(j != null) { %>
                <div class="card border-0 shadow-sm rounded-4">
                    <div class="card-body p-5">
                        
                        <div class="d-flex justify-content-between align-items-start mb-4">
                            <div class="d-flex align-items-center">
                                <div class="bg-primary bg-opacity-10 p-3 rounded-4 me-4">
                                    <i class="fa fa-briefcase fa-3x text-primary"></i>
                                </div>
                                <div>
                                    <h2 class="fw-bold text-dark mb-1"><%=j.getTitle()%></h2>
                                    <p class="text-muted mb-0"><i class="fa fa-building me-1"></i> Tech Solutions Inc.</p>
                                </div>
                            </div>
                            <span class="badge bg-success bg-opacity-10 text-success border border-success rounded-pill px-3 py-2">
                                <i class="fa fa-clock me-1"></i> <%=j.getStatus()%>
                            </span>
                        </div>

                        <div class="d-flex flex-wrap gap-3 mb-4">
                            <span class="badge bg-light text-dark border py-2 px-3 fw-medium"><i class="fa fa-location-dot text-danger me-2"></i> <%=j.getLocation()%></span>
                            <span class="badge bg-light text-dark border py-2 px-3 fw-medium"><i class="fa fa-tags text-info me-2"></i> <%=j.getCategory()%></span>
                            <span class="badge bg-light text-dark border py-2 px-3 fw-medium"><i class="fa fa-calendar-alt text-secondary me-2"></i> Posted: <%=j.getPdate()%></span>
                        </div>

                        <hr class="text-muted opacity-25 mb-4">

                        <h5 class="fw-bold mb-3">Job Description</h5>
                        <p class="text-muted mb-5" style="line-height: 1.8; font-size: 1.05rem;">
                            <%=j.getDescription()%>
                        </p>
                        
                        <div class="d-grid gap-2 d-md-flex justify-content-md-start">
                            <c:choose>
                                <c:when test="${userobj.role eq 'admin'}">
                                    <a href="edit_job.jsp?id=<%=j.getId()%>" class="btn btn-success px-4 py-2 fw-bold"><i class="fa fa-edit me-2"></i>Edit Job</a>
                                    <a href="delete?id=<%=j.getId()%>" class="btn btn-outline-danger px-4 py-2 fw-bold"><i class="fa fa-trash me-2"></i>Delete Job</a>
                                </c:when>
                                <c:otherwise>
                                    <button class="btn btn-primary px-5 py-2 fw-bold shadow-sm" data-bs-toggle="modal" data-bs-target="#applyModal">
                                        <i class="fa fa-paper-plane me-2"></i>Apply Now
                                    </button>
                                </c:otherwise>
                            </c:choose>
                            <a href="view_jobs.jsp" class="btn btn-light px-4 py-2 fw-bold"><i class="fa fa-arrow-left me-2"></i>Back to Jobs</a>
                        </div>

                    </div>
                </div>

                <!-- Apply Modal -->
                <div class="modal fade" id="applyModal" tabindex="-1" aria-labelledby="applyModalLabel" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content border-0 shadow">
                            <div class="modal-header text-white" style="background-color: #0056b3;">
                                <h5 class="modal-title fw-bold" id="applyModalLabel"><i class="fa fa-file-signature me-2"></i>Submit Application</h5>
                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>
                            <div class="modal-body p-4">
                                <h6 class="fw-bold text-dark mb-4">Applying for: <span class="text-primary"><%=j.getTitle()%></span></h6>
                                <form action="one_view.jsp" method="get">
                                    <input type="hidden" name="id" value="<%=j.getId()%>">
                                    <input type="hidden" name="msg" value="Your application for <%=j.getTitle()%> has been submitted successfully!">
                                    
                                    <div class="mb-3">
                                        <label class="form-label fw-medium">Full Name</label>
                                        <input type="text" class="form-control" value="${userobj.name}" readonly>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label fw-medium">Email Address</label>
                                        <input type="email" class="form-control" value="${userobj.email}" readonly>
                                    </div>
                                    <div class="mb-4">
                                        <label class="form-label fw-medium">Upload Resume (PDF/DOCX)</label>
                                        <input class="form-control" type="file" accept=".pdf,.doc,.docx" required>
                                    </div>
                                    <div class="d-grid">
                                        <button type="submit" class="btn btn-primary btn-lg fw-bold shadow-sm">Submit Application</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>

                <% } else { %>
                <div class="text-center py-5">
                    <i class="fa fa-triangle-exclamation fa-4x text-warning mb-3"></i>
                    <h3 class="fw-bold">Job Not Found</h3>
                    <p class="text-muted">The job you are looking for does not exist or has been removed.</p>
                    <a href="view_jobs.jsp" class="btn btn-primary mt-3"><i class="fa fa-arrow-left me-2"></i>Go Back</a>
                </div>
                <% } %>
            </div>
        </div>
    </main>

    <jsp:include page="components/footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>