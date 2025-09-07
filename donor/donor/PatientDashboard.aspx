<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PatientDashboard.aspx.cs" Inherits="donor.PatientDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Patient Dashboard - HOPEDROPS</title>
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
            color: #0dcaf0;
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
            background: #0dcaf0;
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
            <a href="PatientDashboard.aspx" class="active"><i class="bi bi-speedometer2"></i> Dashboard</a>
            <a href="Home.aspx"><i class="bi bi-box-arrow-right"></i> Logout</a>
        </div>

        <!-- Main Content -->
        <div class="content">
            <h2 class="mb-4">Welcome, <asp:Label ID="lblPatientName" runat="server" Text=""></asp:Label></h2>

            <!-- Request Blood -->
            <div class="card card-custom">
                <div class="card-header bg-danger text-white">
                    <i class="bi bi-droplet-half"></i> Request Blood
                </div>
                <div class="card-body">
                    <div class="row mb-3">
                        <label class="col-sm-3 col-form-label">Blood Group:</label>
                        <div class="col-sm-9">
                            <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-select">
                                <asp:ListItem Text="A+" Value="A+"></asp:ListItem>
                                <asp:ListItem Text="A-" Value="A-"></asp:ListItem>
                                <asp:ListItem Text="B+" Value="B+"></asp:ListItem>
                                <asp:ListItem Text="B-" Value="B-"></asp:ListItem>
                                <asp:ListItem Text="AB+" Value="AB+"></asp:ListItem>
                                <asp:ListItem Text="AB-" Value="AB-"></asp:ListItem>
                                <asp:ListItem Text="O+" Value="O+"></asp:ListItem>
                                <asp:ListItem Text="O-" Value="O-"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="row mb-3">
                        <label class="col-sm-3 col-form-label">Units Required:</label>
                        <div class="col-sm-9">
                            <asp:TextBox ID="txtUnits" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row mb-3">
                        <label class="col-sm-3 col-form-label">Required Date:</label>
                        <div class="col-sm-9">
                            <asp:TextBox ID="txtRequiredDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row mb-3">
                        <label class="col-sm-3 col-form-label">Contact Info:</label>
                        <div class="col-sm-9">
                            <asp:TextBox ID="txtContactInfo" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                    <asp:Button ID="btnRequestBlood" runat="server" CssClass="btn btn-danger" Text="Submit Request" OnClick="btnRequestBlood_Click" />
                    <asp:Label ID="lblRequestMsg" runat="server" CssClass="text-success d-block mt-2"></asp:Label>
                </div>
            </div>

            <!-- Request History -->
            <div class="card card-custom">
                <div class="card-header bg-primary text-white">
                    <i class="bi bi-clock-history"></i> Request History
                </div>
                <div class="card-body gridview">
                    <asp:GridView ID="gvRequestHistory" runat="server" CssClass="table table-striped table-bordered" AutoGenerateColumns="False">
                        <Columns>
                            <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                            <asp:BoundField DataField="Units" HeaderText="Units" />
                            <asp:BoundField DataField="RequiredDate" HeaderText="Required Date" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                            <asp:BoundField DataField="RequestedAt" HeaderText="Requested At" DataFormatString="{0:yyyy-MM-dd}" />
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
