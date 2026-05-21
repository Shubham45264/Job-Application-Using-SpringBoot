
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Job | Telusko Job Portal</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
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

        /* ===== FORM CONTAINER ===== */

        .form-container{
            min-height:90vh;
            display:flex;
            justify-content:center;
            align-items:center;
            padding:40px 15px;
        }

        .glass-card{
            width:100%;
            max-width:700px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(14px);
            border-radius:25px;
            padding:40px;
            box-shadow:0 8px 30px rgba(0,0,0,0.25);
            animation: fadeIn 0.7s ease;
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

        .glass-card h2{
            color:white;
            font-weight:700;
            text-align:center;
            margin-bottom:30px;
        }

        /* ===== LABELS ===== */

        .form-label{
            color:white;
            font-weight:500;
            margin-bottom:8px;
        }

        /* ===== INPUTS ===== */

        .form-control,
        .form-select{
            border:none;
            border-radius:12px;
            padding:12px 15px;
            background: rgba(255,255,255,0.9);
            transition:0.3s;
        }

        .form-control:focus,
        .form-select:focus{
            box-shadow:0 0 15px rgba(255,255,255,0.5);
            transform:scale(1.01);
        }

        textarea{
            resize:none;
        }

        /* ===== MULTI SELECT ===== */

        select[multiple]{
            height:180px;
        }

        /* ===== BUTTON ===== */

        .submit-btn{
            width:100%;
            border:none;
            padding:14px;
            border-radius:50px;
            background: linear-gradient(45deg,#ff9f1c,#ffbf69);
            color:#222;
            font-size:18px;
            font-weight:600;
            margin-top:20px;
            transition:0.3s ease;
        }

        .submit-btn:hover{
            transform:scale(1.03);
            box-shadow:0 10px 25px rgba(255,191,105,0.4);
        }

        /* ===== RESPONSIVE ===== */

        @media(max-width:768px){

            .glass-card{
                padding:25px;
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

<!-- ===== FORM SECTION ===== -->

<div class="form-container">

    <div class="glass-card">

        <h2>🚀 Post a New Job</h2>

        <form action="handleForm" method="post">

            <div class="mb-3">
                <label class="form-label">Post ID</label>
                <input type="text"
                       class="form-control"
                       name="postId"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Post Profile</label>
                <input type="text"
                       class="form-control"
                       name="postProfile"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Post Description</label>
                <textarea class="form-control"
                          name="postDesc"
                          rows="4"
                          required></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Required Experience</label>
                <input type="number"
                       class="form-control"
                       name="reqExperience"
                       required>
            </div>

            <div class="mb-3">
                <label class="form-label">Tech Stack</label>

                <select multiple
                        class="form-select"
                        name="postTechStack"
                        required>

                    <option>Java</option>
                    <option>Spring Boot</option>
                    <option>Hibernate</option>
                    <option>MySQL</option>
                    <option>JavaScript</option>
                    <option>React</option>
                    <option>Angular</option>
                    <option>Node.js</option>
                    <option>Python</option>
                    <option>Django</option>
                    <option>Docker</option>
                    <option>Kubernetes</option>
                    <option>AWS</option>
                    <option>Azure</option>
                    <option>Machine Learning</option>
                    <option>Artificial Intelligence</option>

                </select>

            </div>

            <button type="submit" class="submit-btn">
                Submit Job
            </button>

        </form>

    </div>

</div>

<!-- Bootstrap JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
```
