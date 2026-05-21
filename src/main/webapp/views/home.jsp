<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Telusko Job Portal</title>

    <!-- Bootstrap -->
    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
            rel="stylesheet">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family: 'Poppins', sans-serif;
        }

        body{
            min-height:100vh;
            background: linear-gradient(135deg,#1e3c72,#2a5298,#4facfe);
            overflow-x:hidden;
        }

        /* ===== NAVBAR ===== */

        .navbar{
            background: rgba(255,255,255,0.12) !important;
            backdrop-filter: blur(12px);
            padding:15px 30px;
            box-shadow:0 4px 20px rgba(0,0,0,0.2);
        }

        .navbar-brand{
            color:white !important;
            font-size:32px !important;
            font-weight:700;
            letter-spacing:1px;
        }

        .nav-link{
            color:white !important;
            font-size:18px;
            margin-left:20px;
            transition:0.3s;
            font-weight:500;
        }

        .nav-link:hover{
            color:#ffd166 !important;
            transform:translateY(-2px);
        }

        /* ===== HERO SECTION ===== */

        .hero-section{
            height:85vh;
            display:flex;
            justify-content:center;
            align-items:center;
            text-align:center;
            color:white;
            padding:20px;
        }

        .hero-content h1{
            font-size:60px;
            font-weight:700;
            margin-bottom:20px;
        }

        .hero-content p{
            font-size:22px;
            color:#f1f1f1;
            margin-bottom:40px;
        }

        /* ===== CARDS ===== */

        .job-card{
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(14px);
            border:none;
            border-radius:25px;
            padding:40px 25px;
            transition:0.4s ease;
            box-shadow:0 8px 25px rgba(0,0,0,0.2);
        }

        .job-card:hover{
            transform:translateY(-12px) scale(1.03);
            box-shadow:0 15px 35px rgba(0,0,0,0.3);
        }

        .job-card h2{
            color:white;
            font-weight:600;
            margin-bottom:20px;
        }

        /* ===== BUTTONS ===== */

        .custom-btn{
            background: linear-gradient(45deg,#ff9f1c,#ffbf69);
            border:none;
            padding:12px 30px;
            font-size:18px;
            font-weight:600;
            border-radius:50px;
            color:#222;
            transition:0.3s ease;
            text-decoration:none;
            display:inline-block;
        }

        .custom-btn:hover{
            transform:scale(1.08);
            color:black;
            box-shadow:0 10px 25px rgba(255,191,105,0.4);
        }

        /* ===== RESPONSIVE ===== */

        @media(max-width:768px){

            .hero-content h1{
                font-size:40px;
            }

            .hero-content p{
                font-size:18px;
            }

            .navbar-brand{
                font-size:24px !important;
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

<!-- ===== HERO SECTION ===== -->

<section class="hero-section">

    <div class="container">

        <div class="hero-content">

            <h1>Find Your Dream Job 🚀</h1>

            <p>
                Explore opportunities, apply for jobs,
                and build your future with confidence.
            </p>

            <div class="row g-4 justify-content-center mt-4">

                <!-- CARD 1 -->

                <div class="col-md-5">

                    <div class="job-card">

                        <h2>View All Jobs</h2>

                        <a href="/viewalljobs"
                           class="custom-btn">

                            Explore Jobs

                        </a>

                    </div>

                </div>

                <!-- CARD 2 -->

                <div class="col-md-5">

                    <div class="job-card">

                        <h2>Add New Job</h2>

                        <a href="/addjob"
                           class="custom-btn">

                            Add Job

                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</section>

<!-- Bootstrap JS -->

<script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>