<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Sign_up.aspx.cs" Inherits="donor.Sign_up" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Sign Up - HOPEDROPS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background-color: #fff5f5; /* light blood-like background */
            font-family: 'Segoe UI', sans-serif;
        }
        .card-custom {
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
        .card-header {
            background: linear-gradient(90deg, #b71c1c, #f44336);
            color: #fff;
            font-weight: bold;
            text-align: center;
        }
        .btn-blood {
            background-color: #b71c1c;
            color: #fff;
            border: none;
        }
        .btn-blood:hover {
            background-color: #f44336;
            color: #fff;
        }
        .form-label {
            font-weight: 500;
        }
        .card-footer a {
            color: #b71c1c;
            font-weight: 500;
            text-decoration: none;
        }
        .card-footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="card card-custom">
                        <div class="card-header">
                            <h3 class="mb-0">Register - HOPEDROPS</h3>
                        </div>
                        <div class="card-body">
                            <div class="form-group mb-3">
                                <label class="form-label">Username</label>
                                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter Username"></asp:TextBox>
                            </div>

                            <div class="form-group mb-3">
                                <label class="form-label">Password</label>
                                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter Password"></asp:TextBox>
                            </div>

                            <div class="form-group mb-3">
                                <label class="form-label">Address</label>
                                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Enter Address"></asp:TextBox>
                            </div>

                            <div class="form-group mb-3">
                                <label class="form-label">Email</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter Email"></asp:TextBox>
                            </div>

                            <div class="form-group mb-3">
                                <label class="form-label">Gender</label>
                                <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="-- Select Gender --" Value=""></asp:ListItem>
                                    <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                                    <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="form-group mb-3">
                                <label class="form-label">NIC</label>
                                <asp:TextBox ID="txtNIC" runat="server" CssClass="form-control" placeholder="Enter NIC"></asp:TextBox>
                            </div>

                            <div class="form-group mb-3">
                                <label class="form-label">Blood Type</label>
                                <asp:DropDownList ID="ddlBloodType" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="-- Select Blood Type --" Value=""></asp:ListItem>
                                    <asp:ListItem>A+</asp:ListItem>
                                    <asp:ListItem>A-</asp:ListItem>
                                    <asp:ListItem>B+</asp:ListItem>
                                    <asp:ListItem>B-</asp:ListItem>
                                    <asp:ListItem>AB+</asp:ListItem>
                                    <asp:ListItem>AB-</asp:ListItem>
                                    <asp:ListItem>O+</asp:ListItem>
                                    <asp:ListItem>O-</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="form-group mb-3">
                                <label class="form-label">Role</label>
                                <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="-- Select Role --" Value=""></asp:ListItem>
                                    <asp:ListItem>Donor</asp:ListItem>
                                    <asp:ListItem>Patient</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="d-grid mb-3">
                                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn btn-blood" OnClick="btnRegister_Click" />
                            </div>
                            <asp:Label ID="lblMessage" runat="server" CssClass="text-success fw-bold"></asp:Label>
                        </div>
                        <div class="card-footer text-center">
                            <small>Already have an account? <a href="Login.aspx">Login here</a></small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
