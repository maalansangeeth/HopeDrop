<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="donor.AdminDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard - HOPEDROPS</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Icons -->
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
        .gridview table {
            width: 100%;
        }
        .gridview th {
            background: #212529;
            color: #fff;
            text-align: center;
            padding: 10px;
        }
        .gridview td {
            padding: 10px;
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <!-- Sidebar -->
        <div class="sidebar">
            <h3>HOPEDROPS</h3>
            <a href="AdminDashboard.aspx" class="active"><i class="bi bi-speedometer2"></i> Dashboard</a>
            <a href="AddBlood.aspx"><i class="bi bi-bank"></i> Add Blood Banks</a>
            <a href="Home.aspx"><i class="bi bi-box-arrow-right"></i> Logout</a>
        </div>

        <!-- Main Content -->
        <div class="content">
            <h2 class="mb-4">Welcome, Admin</h2>

            <!-- Blood Stock Management -->
            <div class="card card-custom">
                <div class="card-header bg-dark text-white">
                    <i class="bi bi-droplet-half"></i> Blood Stock Management
                </div>
                <div class="card-body gridview">
                    <asp:GridView ID="gvBloodStock" runat="server" CssClass="table table-bordered table-striped" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" ReadOnly="True" />
                            <asp:BoundField DataField="UnitsAvailable" HeaderText="Units Available" />
                        </Columns>
                    </asp:GridView>
                    <asp:Button ID="btnUpdateStock" runat="server" CssClass="btn btn-warning mt-2" Text="Update Stock" OnClick="btnUpdateStock_Click" />
                    <asp:Label ID="lblStockMsg" runat="server" CssClass="text-success d-block mt-2"></asp:Label>
                </div>
            </div>

            <!-- Approved Requests -->
            <div class="card card-custom">
                <div class="card-header bg-danger text-white">
                    <i class="bi bi-person-lines-fill"></i> Approved Blood Requests
                </div>
                <div class="card-body gridview">
                    <asp:GridView ID="gvApprovedRequests" runat="server" CssClass="table table-bordered table-hover"
                        AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="RequestId" HeaderText="Request ID" ReadOnly="True" />
                            <asp:BoundField DataField="PatientUsername" HeaderText="Patient" />
                            <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                            <asp:BoundField DataField="Units" HeaderText="Units" />
                            <asp:BoundField DataField="RequiredDate" HeaderText="Required Date" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="ContactInfo" HeaderText="Contact Info" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>



            <!-- Donation History -->
            <div class="card card-custom">
                <div class="card-header bg-primary text-white">
                    <i class="bi bi-clock-history"></i> Donation History
                </div>
                <div class="card-body gridview">
                    <asp:GridView ID="gvDonations" runat="server" CssClass="table table-striped table-bordered" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="Username" HeaderText="Donor" />
                            <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                            <asp:BoundField DataField="Units" HeaderText="Units" />
                            <asp:BoundField DataField="DonatedAt" HeaderText="Donated At" DataFormatString="{0:yyyy-MM-dd}" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>


            <a href="http://127.0.0.1:5000/predict" class="btn btn-danger btn-lg">
    <i class="bi bi-box-arrow-up-right"></i> Go to Prediction
</a>


            <!-- Donor Suggestions -->
            <div class="card card-custom">
                <div class="card-header bg-success text-white">
                    <i class="bi bi-people"></i> Donor Matching Suggestions
                </div>
                <div class="card-body gridview">
                    <asp:GridView ID="gvDonorSuggestions" runat="server" CssClass="table table-hover table-bordered" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="Username" HeaderText="Donor" />
                            <asp:BoundField DataField="BloodType" HeaderText="Blood Type" />
                            <asp:BoundField DataField="LastDonationDate" HeaderText="Last Donation Date" DataFormatString="{0:yyyy-MM-dd}" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>


    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
