<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DonorDashboard.aspx.cs" Inherits="donor.DonorDashboard" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Donor Dashboard - HOPEDROPS</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
        }
        .sidebar {
            height: 100vh;
            background: #212529;
            color: #fff;
            position: fixed;
            width: 250px;
            top: 0;
            left: 0;
            padding-top: 20px;
        }
        .sidebar h3 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: bold;
            color: #f8d210;
        }
        .sidebar a {
            display: block;
            padding: 12px 20px;
            color: #adb5bd;
            text-decoration: none;
            margin: 5px 0;
            border-radius: 6px;
        }
        .sidebar a:hover, .sidebar a.active {
            background: #f8d210;
            color: #212529;
        }
        .content {
            margin-left: 260px;
            padding: 20px;
        }
        .card-custom {
            border-radius: 12px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            margin-bottom: 25px;
        }
        h2 {
            font-weight: 600;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <!-- Sidebar -->
        <div class="sidebar">
            <h3>HOPEDROPS</h3>
            <a href="DonorDashboard.aspx" class="active"><i class="bi bi-speedometer2"></i> Dashboard</a>
            <a href="Home.aspx"><i class="bi bi-box-arrow-right"></i> Logout</a>
        </div>

        <!-- Main Content -->
        <div class="content">
            <h2>Welcome Donor, <asp:Label ID="lblDonorName" runat="server"></asp:Label></h2>

            <!-- Profile Card -->
            <div class="card card-custom" id="profile">
                <div class="card-header bg-dark text-white">
                    <i class="bi bi-person-circle"></i> Your Profile
                </div>
                <div class="card-body">
                    <asp:Label ID="lblProfile" runat="server" CssClass="form-text"></asp:Label>
                </div>
            </div>

            <!-- Donate Blood -->
            <div class="card card-custom" id="donate">
                <div class="card-header bg-danger text-white">
                    <i class="bi bi-droplet-half"></i> Donate Blood
                </div>
                <div class="card-body">
                    <div class="form-group mb-2">
                        <label>Units (450ml per unit)</label>
                        <asp:TextBox ID="txtUnits" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnDonate" runat="server" Text="Donate" CssClass="btn btn-success mt-2" OnClick="btnDonate_Click" />
                    <asp:Label ID="lblDonateMsg" runat="server" CssClass="text-success d-block mt-2"></asp:Label>
                </div>
            </div>

            <!-- Donation History -->
            <div class="card card-custom" id="history">
                <div class="card-header bg-primary text-white">
                    <i class="bi bi-clock-history"></i> Donation History
                </div>
                <div class="card-body">
                    <asp:GridView ID="gvHistory" runat="server" CssClass="table table-bordered table-striped"></asp:GridView>
                </div>
            </div>

            <!-- Update Profile -->
            <div class="card card-custom" id="update">
                <div class="card-header bg-success text-white">
                    <i class="bi bi-pencil-square"></i> Update Profile
                </div>
                <div class="card-body">
                    <div class="form-group mb-2">
                        <label>Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="form-group mb-2">
                        <label>Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="form-group mb-2">
                        <label>Phone</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnUpdateProfile" runat="server" Text="Update Profile" CssClass="btn btn-primary mt-2" OnClick="btnUpdateProfile_Click" />
                    <asp:Label ID="lblUpdateMsg" runat="server" CssClass="text-success d-block mt-2"></asp:Label>
                </div>
            </div>
        </div>
    </form>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
