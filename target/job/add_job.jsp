
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Insert title here</title>
        <%@include file="all_component/all_css.jsp" %>
    </head>
    <body class="bg-light d-flex flex-column min-vh-100">
        <c:if test="${userobj.role ne 'admin' }">
            <c:redirect url="login.jsp"></c:redirect>
        </c:if>
        <%@include file="components/navbar.jsp"%>

        <main class="flex-shrink-0 mb-5">
            <section class="admin-hero text-center shadow-sm mb-4" style="background: linear-gradient(120deg, rgba(40, 167, 69, 0.9), rgba(33, 136, 56, 0.9)), url('img/j2.jpg') center/cover no-repeat; padding: 3rem 0; color: white;">
                <div class="container">
                    <div class="admin-icon mx-auto bg-white bg-opacity-25 mb-3" style="width: 60px; height: 60px; display: flex; align-items: center; justify-content: center; border-radius: 15px;">
                        <i class="fas fa-plus-circle fa-2x"></i>
                    </div>
                    <h2 class="fw-bold">Post a New Job</h2>
                    <p class="lead opacity-75">Fill in the details below to create a new job opportunity.</p>
                </div>
            </section>

            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-lg-10">
                        <div class="card border-0 shadow-sm rounded-4">
                            <div class="card-body p-4 p-md-5">
                                <c:if test="${not empty succMsg }">
                                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                                        <i class="fas fa-check-circle me-2"></i> ${ succMsg }
                                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                                    </div>
                                    <c:remove var="succMsg" />
                                </c:if>

                                <form action="add_job" method="post">
                                    <div class="mb-4">
                                        <label class="form-label fw-bold">Job Title</label>
                                        <input type="text" name="title" required class="form-control form-control-lg shadow-none" placeholder="e.g. Senior Software Engineer">
                                    </div>

                                    <div class="row g-3 mb-4">
                                        <div class="col-md-4">
                                            <label class="form-label fw-bold">Location</label>
                                            <select name="location" class="form-select shadow-none" required>
                                                <option value="" disabled selected>Select Location</option>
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
                                        <div class="col-md-4">
                                            <label class="form-label fw-bold">Category</label>
                                            <select class="form-select shadow-none" name="category" required>
                                                <option value="" disabled selected>Select Category</option>
                                                <option value="IT">IT</option>
                                                <option value="Developer">Developer</option>
                                                <option value="Banking">Banking</option>
                                                <option value="Engineer">Engineer</option>
                                                <option value="Teacher">Teacher</option>
                                            </select>
                                        </div>
                                        <div class="col-md-4">
                                            <label class="form-label fw-bold">Status</label>
                                            <select class="form-select shadow-none" name="status">
                                                <option value="Active">Active</option>
                                                <option value="Inactive">Inactive</option>
                                            </select>
                                        </div>
                                    </div>

                                    <div class="mb-4">
                                        <label class="form-label fw-bold">Job Description</label>
                                        <textarea required rows="6" name="desc" class="form-control shadow-none" placeholder="Describe the role, responsibilities, and requirements..."></textarea>
                                    </div>

                                    <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                        <a href="admin.jsp" class="btn btn-light px-4 py-2 fw-bold">Cancel</a>
                                        <button type="submit" class="btn btn-success px-5 py-2 fw-bold shadow-sm">Publish Job Posting</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <jsp:include page="components/footer.jsp"/>
    </body>

</html>
