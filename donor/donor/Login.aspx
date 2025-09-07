<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="donor.Login" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login - HOPEDROPS</title>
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
                <div class="col-md-5">
                    <div class="card card-custom">
                        <div class="card-header">
                            <h3 class="mb-0">Login - HOPEDROPS</h3>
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

                            <div class="d-grid mb-3">
                                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-blood" OnClick="btnLogin_Click" />
                            </div>

                            <asp:Label ID="lblMessage" runat="server" CssClass="text-danger fw-bold d-block text-center"></asp:Label>
                        </div>
                        <div class="card-footer text-center">
                            <small>Don't have an account? <a href="Sign_up.aspx">Sign up here</a></small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
