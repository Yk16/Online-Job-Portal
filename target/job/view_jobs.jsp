<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.entity.Jobs, java.util.List, com.DB.DBConnect, com.dao.JobDAO" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<% 
   JobDAO dao = new JobDAO(DBConnect.getConn());
   request.setAttribute("jobs", dao.getAllJobs());
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Jobs | Job Portal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="d-flex flex-column min-vh-100">
    
    <c:if test="${empty userobj}">
        <c:redirect url="login.jsp"></c:redirect>
    </c:if>

    <jsp:include page="components/navbar.jsp" />

    <main class="container py-5 flex-shrink-0">
        <div class="row mb-5 text-center">
            <div class="col-12">
                <h2 class="fw-bold text-dark mb-2">Available Jobs</h2>
                <div style="width: 50px; height: 3px; background-color: #007bff; margin: 0 auto;" class="mb-3"></div>
                <p class="text-muted">Discover roles that match your skills and aspirations</p>
                
                <c:if test="${not empty succMsg}">
                    <div class="alert alert-success alert-dismissible fade show mx-auto shadow-sm" style="max-width: 600px;" role="alert">
                        <i class="fa fa-check-circle me-2"></i> ${succMsg}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <c:remove var="succMsg" />
                </c:if>
            </div>
        </div>

        <c:choose>
            <c:when test="${empty jobs}">
                <div class="text-center py-5">
                    <i class="fa fa-box-open fa-4x text-muted opacity-50 mb-3"></i>
                    <h4 class="text-secondary fw-semibold">No jobs available currently</h4>
                    <p class="text-muted">Please check back later for new opportunities.</p>
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                    <c:forEach var="job" items="${jobs}">
                        <div class="col">
                            <div class="card job-card h-100">
                                <div class="card-body">
                                    <h5 class="card-title mb-3 fs-5">${job.title}</h5>
                                    
                                    <div class="badge-group mb-3">
                                        <span class="badge bg-light text-dark border"><i class="fa fa-location-dot text-danger me-1"></i> ${job.location}</span>
                                        <span class="badge bg-light text-dark border"><i class="fa fa-tags text-primary-custom me-1"></i> ${job.category}</span>
                                        
                                        <c:choose>
                                            <c:when test="${job.status eq 'Active'}">
                                                <span class="badge bg-success bg-opacity-10 text-success border border-success"><i class="fa fa-circle-check me-1"></i> Active</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-secondary bg-opacity-10 text-secondary border border-secondary"><i class="fa fa-circle-xmark me-1"></i> Inactive</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    
                                    <p class="card-text text-muted small">${job.description}</p>
                                </div>
                                <div class="card-footer bg-transparent border-top p-3 d-flex justify-content-between align-items-center">
                                    <span class="text-muted small"><i class="fa fa-calendar-alt me-1"></i> ${job.pdate}</span>
                                    
                                    <c:choose>
                                        <c:when test="${userobj.role eq 'admin'}">
                                            <div class="btn-group gap-2 d-flex">
                                                <a href="edit_job.jsp?id=${job.id}" class="btn btn-outline-success btn-sm rounded"><i class="fa fa-edit"></i> Edit</a>
                                                <a href="delete?id=${job.id}" class="btn btn-outline-danger btn-sm rounded"><i class="fa fa-trash"></i> Delete</a>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="btn-group gap-2 d-flex">
                                                <a href="one_view.jsp?id=${job.id}" class="btn btn-outline-primary btn-sm rounded"><i class="fa fa-eye"></i> View</a>
                                                <button class="btn btn-primary btn-sm px-4 rounded apply-btn" 
                                                        data-bs-toggle="modal" 
                                                        data-bs-target="#applyModal" 
                                                        data-job-id="${job.id}" 
                                                        data-job-title="${job.title}">
                                                    <i class="fa fa-paper-plane"></i> Apply
                                                </button>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </main>

    <!-- Single Apply Modal (Outside Loop) -->
    <div class="modal fade" id="applyModal" tabindex="-1" aria-labelledby="applyModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow">
                <div class="modal-header text-white" style="background-color: #0056b3;">
                    <h5 class="modal-title fw-bold" id="applyModalLabel"><i class="fa fa-file-signature me-2"></i>Apply for Job</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4">
                    <h6 class="fw-bold text-dark mb-4">Applying for: <span class="text-primary" id="modalJobTitle"></span></h6>
                    <form action="view_jobs.jsp" method="get">
                        <input type="hidden" name="succMsg" id="modalSuccMsg">
                        
                        <div class="mb-3">
                            <label class="form-label fw-medium"><i class="fa fa-user text-muted me-2"></i>Full Name</label>
                            <input type="text" class="form-control" value="${userobj.name}" readonly>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-medium"><i class="fa fa-envelope text-muted me-2"></i>Email Address</label>
                            <input type="email" class="form-control" value="${userobj.email}" readonly>
                        </div>
                        <div class="mb-4">
                            <label class="form-label fw-medium"><i class="fa fa-file-pdf text-muted me-2"></i>Upload Resume</label>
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

    <jsp:include page="components/footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const applyButtons = document.querySelectorAll('.apply-btn');
            const modalJobTitle = document.getElementById('modalJobTitle');
            const modalSuccMsg = document.getElementById('modalSuccMsg');

            applyButtons.forEach(button => {
                button.addEventListener('click', function() {
                    const jobTitle = this.getAttribute('data-job-title');
                    modalJobTitle.textContent = jobTitle;
                    modalSuccMsg.value = `Your application for ${jobTitle} has been submitted successfully!`;
                });
            });
        });
    </script>
</body>

</html>