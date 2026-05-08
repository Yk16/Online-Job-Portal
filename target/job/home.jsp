<%@page import="com.entity.Jobs"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.JobDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>   
<% 
   JobDAO dao = new JobDAO(DBConnect.getConn());
   List<Jobs> list = dao.getAllJobsForUser();
   request.setAttribute("jobs", list);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User | View Jobs</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="d-flex flex-column min-vh-100" style="background-color: #f8f9fa;">

    <c:if test="${empty userobj}">
        <c:redirect url="login.jsp" />
    </c:if> 

    <jsp:include page="components/navbar.jsp" />

    <main class="container py-5 flex-shrink-0">
        
        <div class="row mb-5 text-center">
            <div class="col-12">
                <h2 class="fw-bold text-dark mb-2">Find Your Dream Job</h2>
                <div style="width: 50px; height: 3px; background-color: #007bff; margin: 0 auto;" class="mb-3"></div>
                <p class="text-muted">Use the filter below to match location and category.</p>
                
                <c:if test="${not empty succMsg}">
                    <div class="alert alert-success alert-dismissible fade show mx-auto shadow-sm" style="max-width: 600px;" role="alert">
                        <i class="fa fa-check-circle me-2"></i> ${succMsg}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <c:remove var="succMsg" />
                </c:if> 
            </div>
        </div>

        <!-- Filter Card -->
        <div class="card shadow-sm border-0 rounded-3 mb-5 mx-auto" style="max-width: 800px;">
            <div class="card-body p-4">
                <form class="row g-3 align-items-end" action="more_view.jsp" method="get">
                    <div class="col-md-5">
                        <label for="loc" class="form-label fw-medium text-secondary"><i class="fa fa-location-dot me-2"></i>Location</label>
                        <select name="loc" class="form-select form-select-lg shadow-none border-light-subtle bg-light" id="loc">
                            <option selected value="lo">All Locations</option>
                            <option value="Odisha">Odisha</option>
                            <option value="Jharkhand">Jharkhand</option>
                            <option value="Gujurat">Gujurat</option>
                            <option value="Bhubaneshwar">Bhubaneshwar</option>
                            <option value="Delhi">Delhi</option>
                            <option value="Banglore">Banglore</option>
                            <option value="Chennai">Chennai</option>
                            <option value="Hyderabad">Hyderabad</option>
                        </select>
                    </div>
                    <div class="col-md-5">
                        <label for="cat" class="form-label fw-medium text-secondary"><i class="fa fa-tags me-2"></i>Category</label>
                        <select class="form-select form-select-lg shadow-none border-light-subtle bg-light" id="cat" name="cat">
                            <option value="ca" selected>All Categories</option>
                            <option value="IT">IT</option>
                            <option value="Developer">Developer</option>
                            <option value="Banking">Banking</option>
                            <option value="Engineer">Engineer</option>
                            <option value="Teacher">Teacher</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-primary btn-lg w-100 shadow-sm"><i class="fa fa-search me-2"></i>Find</button>
                    </div>
                </form>
            </div>
        </div>
               
        <!-- Jobs List -->
        <c:choose>
            <c:when test="${empty jobs}">
                <div class="text-center py-5">
                    <i class="fa fa-search fa-3x text-muted opacity-50 mb-3"></i>
                    <h5 class="text-secondary fw-semibold">No jobs found</h5>
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="row row-cols-1 row-cols-lg-2 g-4">
                    <c:forEach var="j" items="${jobs}">
                        <div class="col">
                            <div class="card h-100 border-0 shadow-sm rounded-4 hover-lift">
                                <div class="card-body p-4">
                                    <div class="d-flex justify-content-between align-items-start mb-3">
                                        <div class="d-flex align-items-center">
                                            <div class="bg-primary bg-opacity-10 p-3 rounded-3 me-3">
                                                <i class="fa fa-briefcase fa-2x text-primary"></i>
                                            </div>
                                            <h5 class="card-title fw-bold mb-0 text-dark">${j.title}</h5>
                                        </div>
                                        <span class="badge bg-success bg-opacity-10 text-success border border-success rounded-pill px-3 py-2"><i class="fa fa-clock me-1"></i> Active</span>
                                    </div>
                                    
                                    <p class="text-muted mb-4" style="line-height: 1.6;">
                                        <c:choose>
                                            <c:when test="${j.description.length() > 120}">
                                                ${j.description.substring(0, 120)}...
                                            </c:when>
                                            <c:otherwise>
                                                ${j.description}
                                            </c:otherwise>
                                        </c:choose>
                                    </p>
                                    
                                    <div class="d-flex flex-wrap gap-2 mb-4">
                                        <span class="badge bg-light text-dark border py-2 px-3"><i class="fa fa-location-dot text-danger me-2"></i> ${j.location}</span>
                                        <span class="badge bg-light text-dark border py-2 px-3"><i class="fa fa-tags text-info me-2"></i> ${j.category}</span>
                                    </div>
                                </div>
                                <div class="card-footer bg-white border-top border-light-subtle p-3 d-flex justify-content-between align-items-center rounded-bottom-4">
                                    <small class="text-muted fw-medium"><i class="fa fa-calendar-alt me-1"></i> ${j.pdate}</small>
                                    <a href="one_view.jsp?id=${j.id}" class="btn btn-outline-primary btn-sm px-4 rounded-pill fw-bold hover-bg-primary">View Details</a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </main>

    <jsp:include page="components/footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        .hover-lift { transition: transform 0.2s ease-in-out, box-shadow 0.2s ease-in-out; }
        .hover-lift:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important; }
        .hover-bg-primary:hover { background-color: #0d6efd; color: #fff !important; }
    </style>
</body>
</html>