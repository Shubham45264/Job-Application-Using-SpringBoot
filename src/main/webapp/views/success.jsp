
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ page import="com.example.jobapp.model.JobPost" %>
<%@page isELIgnored="false" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Job Details | Telusko Job Portal</title>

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

        /* ===== PAGE SECTION ===== */

        .details-section{
            min-height:90vh;
            display:flex;
            justify-content:center;
            align-items:center;
            padding:40px 15px;
        }

        /* ===== GLASS CARD ===== */

        .glass-card{
            width:100%;
            max-width:800px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(14px);
            border-radius:25px;
            padding:40px;
            box-shadow:0 8px 30px rgba(0,0,0,0.25);
            animation: fadeIn 0.7s ease;
            color:white;
        }

        @keyframes fadeIn{

            from{
                opacity:0;
                transform:translateY(20px);
            }

            to{
                opacity:1;
                transform:translateY(0);
            }

        }

        .glass-card h1{
            font-size:40px;
            font-weight:700;
            margin-bottom:25px;
            text-align:center;
        }

        .job-title{
            font-size:32px;
            font-weight:600;
            color:#ffd166;
            margin-bottom:20px;
        }

        .info-box{
            background: rgba(255,255,255,0.12);
            padding:18px;
            border-radius:15px;
            margin-bottom:20px;
            transition:0.3s;
        }

        .info-box:hover{
            transform:translateY(-4px);
            background: rgba(255,255,255,0.18);
        }

        .info-title{
            font-weight:600;
            font-size:20px;
            margin-bottom:8px;
            color:#ffdd99;
        }

        .info-content{
            font-size:16px;
            line-height:1.7;
        }

        /* ===== TECH STACK ===== */

        .tech-stack{
            display:flex;
            flex-wrap:wrap;
            gap:12px;
            margin-top:10px;
        }

        .tech-badge{
            background: linear-gradient(45deg,#ff9f1c,#ffbf69);
            color:#222;
            padding:10px 18px;
            border-radius:50px;
            font-weight:600;
            transition:0.3s;
        }

        .tech-badge:hover{
            transform:scale(1.08);
            box-shadow:0 8px 20px rgba(255,191,105,0.4);
        }

        /* ===== BUTTON ===== */

        .back-btn{
            display:inline-block;
            margin-top:25px;
            text-decoration:none;
            background:white;
            color:#1e3c72;
            padding:12px 30px;
            border-radius:50px;
            font-weight:600;
            transition:0.3s;
        }

        .back-btn:hover{
            transform:scale(1.05);
            background:#ffd166;
            color:black;
        }

        /* ===== RESPONSIVE ===== */

        @media(max-width:768px){

            .glass-card{
                padding:25px;
            }

            .glass-card h1{
                font-size:30px;
            }

            .job-title{
                font-size:24px;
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

<%
    JobPost myJobPost = (JobPost) request.getAttribute("jobPost");
%>

<!-- ===== DETAILS SECTION ===== -->

<section class="details-section">

    <div class="glass-card">

        <h1>🚀 Job Details</h1>

        <div class="job-title">
            <%= myJobPost.getPostProfile() %>
        </div>

        <!-- DESCRIPTION -->

        <div class="info-box">

            <div class="info-title">
                📄 Description
            </div>

            <div class="info-content">
                <%= myJobPost.getPostDesc() %>
            </div>

        </div>

        <!-- EXPERIENCE -->

        <div class="info-box">

            <div class="info-title">
                💼 Experience Required
            </div>

            <div class="info-content">
                <%= myJobPost.getReqExperience() %> Years
            </div>

        </div>

        <!-- TECH STACK -->

        <div class="info-box">

            <div class="info-title">
                🛠 Tech Stack
            </div>

            <div class="tech-stack">

                <% for(String tech : myJobPost.getPostTechStack()) { %>

                    <span class="tech-badge">
                        <%= tech %>
                    </span>

                <% } %>

            </div>

        </div>

        <!-- BUTTON -->

        <div class="text-center">

            <a href="viewalljobs" class="back-btn">
                ← Back to Jobs
            </a>

        </div>

    </div>

</section>

<!-- Bootstrap JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
```
