<%@page import="java.util.ArrayList" %>
<%@page import="com.entity.Jobs" %>
<%@page import="java.util.*" %>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.JobDAO" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>   
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Search Results | Job Portal</title>
<%@include file="all_component/all_css.jsp" %>
</head>
<body class="bg-light d-flex flex-column min-vh-100">
    <c:if test="${empty userobj}">
        <c:redirect url="login.jsp" />
    </c:if>
    <%@include file="components/navbar.jsp"%>

    <main class="container py-5 flex-shrink-0">
        <div class="row mb-4">
            <div class="col-12 text-center">
                <h2 class="fw-bold text-dark mb-2">Search Results</h2>
                <div style="width: 50px; height: 3px; background-color: #007bff; margin: 0 auto;" class="mb-4"></div>
            </div>
        </div>

        <div class="row row-cols-1 row-cols-lg-2 g-4">
            <%
                String loc = request.getParameter("loc");
                String cat = request.getParameter("cat");
                JobDAO dao = new JobDAO(DBConnect.getConn());
                List<Jobs> list = null;

                if ("lo".equals(loc) && "ca".equals(cat)) {
                    list = new ArrayList<Jobs>();
                } else if ("lo".equals(loc) || "ca".equals(cat)) {
                    list = dao.getJobsORLocationORCate(cat, loc);
                } else {
                    list = dao.getJobsAndLocationAndCate(cat, loc);
                }

                if (list == null || list.isEmpty()) {
            %>
            <div class="col-12 text-center py-5">
                <i class="fa fa-search fa-3x text-muted opacity-50 mb-3"></i>
                <h4 class="text-secondary fw-semibold">No jobs available for this filter</h4>
                <p class="text-muted">Try adjusting your search criteria.</p>
                <a href="home.jsp" class="btn btn-primary mt-3 px-4">Go Back</a>
            </div>
            <%
                } else {
                    for (Jobs j : list) {
            %>
            <div class="col">
                <div class="card h-100 border-0 shadow-sm rounded-4 hover-lift" style="transition: transform 0.2s ease, box-shadow 0.2s ease;">
                    <div class="card-body p-4">
                        <div class="d-flex justify-content-between align-items-start mb-3">
                            <div class="d-flex align-items-center">
                                <div class="bg-primary bg-opacity-10 p-3 rounded-3 me-3">
                                    <i class="fa fa-briefcase fa-2x text-primary"></i>
                                </div>
                                <h5 class="card-title fw-bold mb-0 text-dark"><%=j.getTitle()%></h5>
                            </div>
                            <span class="badge bg-success bg-opacity-10 text-success border border-success rounded-pill px-3 py-2"><i class="fa fa-clock me-1"></i> Active</span>
                        </div>
                        
                        <p class="text-muted mb-4" style="line-height: 1.6;">
                            <%= j.getDescription().length() > 120 ? j.getDescription().substring(0, 120) + "..." : j.getDescription() %>
                        </p>
                        
                        <div class="d-flex flex-wrap gap-2 mb-4">
                            <span class="badge bg-light text-dark border py-2 px-3"><i class="fa fa-location-dot text-danger me-2"></i> <%=j.getLocation()%></span>
                            <span class="badge bg-light text-dark border py-2 px-3"><i class="fa fa-tags text-info me-2"></i> <%=j.getCategory()%></span>
                        </div>
                    </div>
                    <div class="card-footer bg-white border-top border-light-subtle p-3 d-flex justify-content-between align-items-center rounded-bottom-4">
                        <small class="text-muted fw-medium"><i class="fa fa-calendar-alt me-1"></i> <%=j.getPdate()%></small>
                        <a href="one_view.jsp?id=<%=j.getId()%>" class="btn btn-outline-primary btn-sm px-4 rounded-pill fw-bold">View Details</a>
                    </div>
                </div>
            </div>
            <%
                    }
                }
            %>
        </div>
    </main>

    <jsp:include page="components/footer.jsp"/>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        .hover-lift:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important; }
    </style>
</body>
</html>
