<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddBlood.aspx.cs" Inherits="donor.AddBlood" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Add Blood Entry - HOPEDROPS</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background-color: #fff5f5;
            font-family: 'Segoe UI', sans-serif;
        }
        .navbar {
            background-color: #a30000 !important;
        }
        .navbar-brand, .nav-link {
            color: #fff !important;
            font-weight: 600;
        }
        .card {
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
        }
        .btn-blood {
            background-color: #d90429;
            color: white;
            border-radius: 8px;
        }
        .btn-blood:hover {
            background-color: #a30000;
            color: #fff;
        }
        footer {
            margin-top: 50px;
            background-color: #a30000;
            color: white;
            text-align: center;
            padding: 15px;
        }
    </style>
</head>
<body>
    

    <!-- Form Card -->
    <div class="container mt-5">
        <div class="card p-4">
            <h3 class="text-center text-danger mb-4">🩸 Add Available Blood Entry</h3>
            
            <form id="form1" runat="server">
                <div class="mb-3">
                    <label class="form-label">Facility Name</label>
                    <asp:TextBox ID="txtFacility" runat="server" CssClass="form-control" placeholder="Enter Facility Name" />
                </div>
                <div class="mb-3">
                    <label class="form-label">Blood Group</label>
                    <asp:TextBox ID="txtBloodGroup" runat="server" CssClass="form-control" placeholder="e.g. A+, O-" />
                </div>
                <div class="mb-3">
                    <label class="form-label">Blood Bag Number</label>
                    <asp:TextBox ID="txtBagNumber" runat="server" CssClass="form-control" placeholder="Unique Bag Number" />
                </div>
                <div class="mb-3">
                    <label class="form-label">Component</label>
                    <asp:TextBox ID="txtComponent" runat="server" CssClass="form-control" placeholder="Plasma, Platelets, etc." />
                </div>
                <asp:Button ID="btnSubmit" runat="server" Text="➕ Add Entry" CssClass="btn btn-blood w-100 mt-3" OnClick="btnSubmit_Click" />
            </form>
        </div>
    </div>

    
</body>
</html>
