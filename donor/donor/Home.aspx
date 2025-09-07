<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="donor.Home" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>HOPEDROPS - Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />
    <script
    src="https://unpkg.com/@lottiefiles/dotlottie-wc@0.6.2/dist/dotlottie-wc.js"
    type="module">
    </script>


    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #fff5f5;
            margin: 0;
            padding: 0;
        }

        /* Navbar */
        .navbar {
            background: #8B0000;
        }
        .navbar .navbar-brand, .navbar .nav-link {
            color: #FFD700 !important;
            font-weight: 500;
        }
        .navbar .nav-link:hover {
            color: #fff;
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), url('Images/hero_bg.jpg') no-repeat center center;
            background-size: cover;
            height: 400px;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #FFD700;
            text-align: center;
        }
        .hero h1 {
            font-size: 3rem;
            font-weight: 700;
        }
        .hero p {
            font-size: 1.2rem;
            margin-top: 10px;
        }
        .btn-hero {
            margin-top: 20px;
            background-color: #FFD700;
            color: #8B0000;
            font-weight: 600;
        }
        .btn-hero:hover {
            background-color: #fff;
            color: #8B0000;
        }

        /* Events Section */
        .events {
            padding: 50px 20px;
            background-color: #fff0f0;
        }
        .events h2 {
            text-align: center;
            margin-bottom: 40px;
            color: #8B0000;
            font-weight: 700;
        }
        .card-event {
            border-radius: 12px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }
        .card-event:hover {
            transform: translateY(-5px);
        }
        .card-event .card-header {
            background: #B71C1C;
            color: #fff;
            font-weight: 600;
        }

        /* Mission and Campaign */
        .section-blue {
            background-color: #d6eaff;
            padding: 50px 20px;
        }
        .section-red {
            background-color: #8B0000;
            color: white;
            padding: 50px 20px;
            text-align: center;
        }
        .section-red .btn {
            background-color: #FF6F61;
            border: none;
        }
        .section-red .btn:hover {
            background-color: #fff;
            color: #8B0000;
        }

        /* Footer */
        footer {
            background-color: #8B0000;
            color: #FFD700;
            padding: 20px 0;
            text-align: center;
        }
        footer a {
            color: #FFD700;
            text-decoration: none;
            margin: 0 10px;
        }
        footer a:hover {
            color: #fff;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg">
            <div class="container">
                <a class="navbar-brand" href="#">HOPEDROPS</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="Sign_up.aspx">Register</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Login.aspx">Login</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
        <!-- Hero Section -->
        <section class="hero">
            <div class="container text-center">
                <div class="row align-items-center">
                    <div class="col-md-6 text-light">
                        <h1>Help Save a Life +</h1>
                        <p>Give the Gift of Blood</p>
                        <a href="Sign_up.aspx" class="btn btn-hero btn-lg">Get Started</a>
                    </div>
                    <div class="col-md-6">
                        <dotlottie-wc
                            src="https://lottie.host/6cd534c7-a0e4-4370-a597-15ecc4608d79/caHqP4aLKT.lottie"
                            style="width: 300px; height: 300px;"
                            speed="1"
                            autoplay
                            loop>
                        </dotlottie-wc>
                    </div>
                </div>
            </div>
        </section>



        <!-- Available Blood Table -->
        <section class="section-blue py-5">
            <div class="container">
                <h3 class="text-center mb-4">Available Blood Banks Around You</h3>
                <asp:GridView ID="gvAvailableBlood" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-hover text-center">
                    <Columns>
                        <asp:BoundField DataField="FacilityName" HeaderText="Facility Name" />
                        <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                        <asp:BoundField DataField="BloodBagNumber" HeaderText="Blood Bag Number" />
                        <asp:BoundField DataField="Component" HeaderText="Component" />
                    </Columns>
                </asp:GridView>
            </div>
        </section>

        <!-- Upcoming Donor Events -->
        <section class="events">
            <h2>Upcoming Donor Events</h2>
            <div class="container">
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="card card-event">
                            <div class="card-header">City Blood Drive</div>
                            <div class="card-body">
                                <p><strong>Date:</strong> 10th Sep 2025</p>
                                <p><strong>Location:</strong> Kurunegala Town Hall</p>
                                <p>Come and donate blood to help save lives.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card card-event">
                            <div class="card-header">University Blood Camp</div>
                            <div class="card-body">
                                <p><strong>Date:</strong> 15th Sep 2025</p>
                                <p><strong>Location:</strong> ICBT Kurunegala</p>
                                <p>Students and staff are encouraged to participate.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card card-event">
                            <div class="card-header">Corporate Blood Donation</div>
                            <div class="card-body">
                                <p><strong>Date:</strong> 20th Sep 2025</p>
                                <p><strong>Location:</strong> Main Office Complex</p>
                                <p>Employees are invited to donate and save lives.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Mission & Vision Section -->
        <section class="section-blue text-center">
            <div class="container">
                <div class="row">
                    <div class="col-md-6">
                        <h3>Our Vision</h3>
                        <p class="fst-italic">“To be a unique for the world, securing quality assured blood services through a nationally coordinated system”</p>
                    </div>
                    <div class="col-md-6">
                        <h3>Our Mission</h3>
                        <p class="fst-italic">“To ensure the quality, safety, adequacy and cost effectiveness of the blood supply and related laboratory, clinical, academic and research services in accordance with national requirements and WHO recommendations”</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Organizing a Blood Donation Campaign -->
        <section class="section-red text-light text-center py-5">
            <div class="container">
                <div class="row align-items-center g-4">
                    <div class="col-md-6 text-start">
                        <h3 class="mb-3"><i class="bi bi-people-fill"></i> Start Your Own Blood Donation Campaign</h3>
                        <p>
                            Be a change-maker in your community by organizing a blood donation campaign. With over 85% of national blood collected through mobile drives, your campaign can save lives.
                        </p>
                        <ul class="list-unstyled mt-3">
                            <li><i class="bi bi-check-circle-fill text-warning me-2"></i> Empower local donors</li>
                            <li><i class="bi bi-check-circle-fill text-warning me-2"></i> Coordinate with health services</li>
                            <li><i class="bi bi-check-circle-fill text-warning me-2"></i> Make a national impact</li>
                        </ul>
                    </div>
                    <div class="col-md-6 text-center">
                        <img src="Images/blood_camp_illustration.jpg" alt="Blood Donation Campaign" class="img-fluid" style="max-height: 280px;" />
                    </div>
                </div>
            </div>
        </section>

        <!-- Blood Donation Campaign Guide Section -->
        <section class="section-blue text-center py-5">
            <div class="container">
                <h3 class="mb-3"><i class="bi bi-file-earmark-text-fill text-danger"></i> Blood Donation Campaign Guide</h3>
                <p class="lead" style="max-width: 720px; margin: 0 auto;">
                    Ready to get started? Download our official guide that walks you through planning and executing a successful blood donation campaign.
                    <br /><strong class="text-danger">This version of the guide is available in Sinhala language.</strong>
                </p>
                <a href="files/Blood_Donation_Campaign_Guide.pdf" class="btn btn-danger mt-4" download>
                    <i class="bi bi-download"></i> Download Sinhala Guide (PDF)
                </a>
            </div>
        </section>



        <!-- Footer -->
        <footer>
            <p>&copy; 2025 HOPEDROPS | All Rights Reserved</p>
            <p>
                <a href="#">Facebook</a> | 
                <a href="#">Twitter</a> | 
                <a href="#">Instagram</a>
            </p>
        </footer>

    </form>




    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>










    <!-- Chatbot Toggle Button -->
<div id="chatbot-toggle" 
     style="position: fixed; bottom: 20px; right: 20px; background: #8B0000; color: white; border-radius: 50%; width: 60px; height: 60px; display: flex; justify-content: center; align-items: center; cursor: pointer; font-size: 24px; z-index: 999;">
    💬
</div>

<!-- Chat Window -->
<div id="chatbot-window" 
     style="display:none; position: fixed; bottom: 90px; right: 20px; width: 300px; height: 400px; background: white; border: 2px solid #8B0000; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.2); flex-direction: column; z-index: 999;">
    <div style="background: #8B0000; color: white; padding: 10px; border-radius: 10px 10px 0 0; font-weight: bold;">
        HOPEDROPS Assistant
    </div>
    <div id="chat-messages" style="flex: 1; overflow-y: auto; padding: 10px; font-size: 14px;"></div>
    <div style="display: flex; padding: 5px; border-top: 1px solid #ccc;">
        <input id="chat-input" type="text" class="form-control" placeholder="Type a message..." />
        <button id="chat-send" class="btn btn-danger ms-1">Send</button>
    </div>
</div>

<script>
    // Elements
    const toggleBtn = document.getElementById("chatbot-toggle");
    const chatWindow = document.getElementById("chatbot-window");
    const chatMessages = document.getElementById("chat-messages");
    const chatInput = document.getElementById("chat-input");
    const chatSend = document.getElementById("chat-send");

    // Toggle open/close
    toggleBtn.addEventListener("click", () => {
        if (chatWindow.style.display === "none" || chatWindow.style.display === "") {
            chatWindow.style.display = "flex";  // show
        } else {
            chatWindow.style.display = "none";  // hide
        }
    });

    // Add message
    function addMessage(sender, text) {
        const msgDiv = document.createElement("div");
        msgDiv.style.marginBottom = "10px";
        msgDiv.innerHTML = `<strong>${sender}:</strong> ${text}`;
        chatMessages.appendChild(msgDiv);
        chatMessages.scrollTop = chatMessages.scrollHeight;
    }

    // Send message
    function sendMessage() {
        const text = chatInput.value.trim();
        if (text === "") return;

        addMessage("You", text);
        chatInput.value = "";

        setTimeout(() => {
            let reply = "I'm here to help with HOPEDROPS! 😊";
            if (text.toLowerCase().includes("donate")) {
                reply = "You can register as a donor from the 'Register' page.";
            } else if (text.toLowerCase().includes("need blood")) {
                reply = "Please post a blood request from your patient dashboard.";
            } else if (text.toLowerCase().includes("contact")) {
                reply = "You can contact us at hopedrops@gmail.com 📧.";
            }
            addMessage("Bot", reply);
        }, 500);
    }

    chatSend.addEventListener("click", sendMessage);
    chatInput.addEventListener("keypress", (e) => {
        if (e.key === "Enter") sendMessage();
    });
</script>










</body>
</html>
