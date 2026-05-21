
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" isELIgnored="false"%>

<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>All Jobs | Telusko Job Portal</title>

    <!-- Bootstrap -->

    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
            rel="stylesheet">

    <!-- Google Font -->

    <link
            href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins',sans-serif;
        }

        body{
            min-height:100vh;
            background: linear-gradient(135deg,#1e3c72,#2a5298,#4facfe);
            overflow-x:hidden;
        }

        /* ===== NAVBAR ===== */

        .navbar{
            background: rgba(255,255,255,0.12) !important;
            backdrop-filter: blur(10px);
            padding:15px 30px;
            box-shadow:0 4px 20px rgba(0,0,0,0.2);
        }

        .navbar-brand{
            color:white !important;
            font-size:30px !important;
            font-weight:700;
        }

        .nav-link{
            color:white !important;
            font-size:18px;
            margin-left:18px;
            transition:0.3s;
            font-weight:500;
        }

        .nav-link:hover{
            color:#ffd166 !important;
            transform:translateY(-2px);
        }

        /* ===== PAGE TITLE ===== */

        .page-title{
            text-align:center;
            color:white;
            font-size:48px;
            font-weight:700;
            margin-top:50px;
            margin-bottom:40px;
        }

        /* ===== JOB CARD ===== */

        .job-card{
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(14px);
            border-radius:25px;
            padding:25px;
            color:white;
            height:100%;
            box-shadow:0 8px 25px rgba(0,0,0,0.2);
            transition:0.4s ease;
            border:none;
        }

        .job-card:hover{
            transform:translateY(-10px);
            box-shadow:0 15px 35px rgba(0,0,0,0.3);
        }

        .job-title{
            font-size:28px;
            font-weight:700;
            color:#ffd166;
            margin-bottom:18px;
        }

        .job-info{
            margin-bottom:15px;
            line-height:1.8;
            font-size:16px;
        }

        .job-info strong{
            color:#ffdd99;
        }

        /* ===== TECH STACK ===== */

        .tech-stack{
            display:flex;
            flex-wrap:wrap;
            gap:10px;
            margin-top:10px;
        }

        .tech-badge{
            background: linear-gradient(45deg,#ff9f1c,#ffbf69);
            color:#222;
            padding:8px 16px;
            border-radius:50px;
            font-size:14px;
            font-weight:600;
            transition:0.3s;
        }

        .tech-badge:hover{
            transform:scale(1.08);
            box-shadow:0 8px 20px rgba(255,191,105,0.4);
        }

        /* ===== BUTTON ===== */

        .details-btn{
            margin-top:20px;
            display:inline-block;
            background:white;
            color:#1e3c72;
            padding:10px 22px;
            border-radius:50px;
            text-decoration:none;
            font-weight:600;
            transition:0.3s;
        }

        .details-btn:hover{
            background:#ffd166;
            color:black;
            transform:scale(1.05);
        }

        /* ===== RESPONSIVE ===== */

        @media(max-width:768px){

            .page-title{
                font-size:34px;
            }

            .navbar-brand{
                font-size:22px !important;
            }

            .nav-link{
                margin-left:0;
                margin-top:10px;
            }

        }

    </style>

</head>

<body>

<!-- ===== NAVBAR ===== -->

<nav class="navbar navbar-expand-lg navbar-dark">

    <div class="container-fluid">

        <a class="navbar-brand" href="#">
            CareerConnect Job Portal
        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse" id="navbarNav">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link" href="home">Home</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="viewalljobs">All Jobs</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="https://telusko.com/">Contact</a>
                </li>

            </ul>

        </div>

    </div>

</nav>

<!-- ===== PAGE TITLE ===== -->

<h1 class="page-title">
    🚀 Explore Job Opportunities
</h1>

<!-- ===== JOB LIST ===== -->

<div class="container pb-5">

    <div class="row g-4">

        <c:forEach var="jobPost" items="${jobPosts}">

            <div class="col-lg-6 col-md-12">

                <div class="job-card">

                    <!-- JOB TITLE -->

                    <div class="job-title">
                        ${jobPost.postProfile}
                    </div>

                    <!-- DESCRIPTION -->

                    <div class="job-info">

                        <strong>📄 Description:</strong><br>

                        ${jobPost.postDesc}

                    </div>

                    <!-- EXPERIENCE -->

                    <div class="job-info">

                        <strong>💼 Experience Required:</strong>

                        ${jobPost.reqExperience} Years

                    </div>

                    <!-- TECH STACK -->

                    <div class="job-info">

                        <strong>🛠 Tech Stack:</strong>

                        <div class="tech-stack">

                            <c:forEach var="tech"
                                       items="${jobPost.postTechStack}">

                                <span class="tech-badge">

                                    ${tech}

                                </span>

                            </c:forEach>

                        </div>

                    </div>

                    <!-- BUTTON -->

                    <a href="viewjob?postId=${jobPost.postId}"
                       class="details-btn">

                        View Details →

                    </a>

                </div>

            </div>

        </c:forEach>

    </div>

</div>

<!-- Bootstrap JS -->

<script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>
```
