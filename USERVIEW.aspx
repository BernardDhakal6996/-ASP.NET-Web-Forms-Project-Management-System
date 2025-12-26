<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="USERVIEW.aspx.cs" Inherits="COURSEWORK.Userandproject_view" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="/content/bootstrap.min.css" rel="stylesheet" />
    <style>
        /* Adjusting content area styles */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin-top: 50px;
        }

        .container {
            margin: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            padding: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        /* Styling for the dropdown */
        .dropdown {
            width: 100%;
            padding: 10px;
            font-size: 16px;
            border-radius: 5px;
            border: 1px solid #ddd;
            margin-bottom: 20px;
            background-color: #fff;
        }

        .dropdown:focus {
            border-color: #4CAF50;
            outline: none;
        }

        /* Styling for the table */
        .table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .table th, .table td {
            padding: 15px;
            text-align: center;
            border: 1px solid #ddd;
        }

        .table th {
            background-color: #f8f9fa;
            font-weight: bold;
        }

        .table td {
            background-color: #ffffff;
        }

        .table-hover tbody tr:hover {
            background-color: #f1f1f1;
        }

        .table-bordered {
            border: 1px solid #ddd;
        }

        /* Responsive table design */
        @media (max-width: 768px) {
            .table {
                font-size: 14px;
            }

            .dropdown {
                width: 100%;
                font-size: 14px;
            }
        }
    </style>
</head>

<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav mr-auto">
                <li class="nav-item active">
                    <a class="nav-link" href="Dashboard.aspx">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="USERVIEW.aspx">USER AND PROJECT VIEW</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="Users.aspx">USERS</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="Project.aspx">Project</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="Top 3.aspx">Top3 performers</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="Subtask and User view.aspx">Subtask and User</a>
                </li>
            </ul>
            <form class="form-inline my-2 my-lg-0">
            </form>
        </div>
    </nav>

    <form id="form1" runat="server">
        <div class="container">
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT USER_ID, USER_NAME FROM &quot;User&quot;"></asp:SqlDataSource>

            <div class="form-group">
                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="USER_NAME" DataValueField="USER_ID" CssClass="dropdown">
                </asp:DropDownList>
            </div>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT u.USER_ID, u.USER_NAME, u.USER_EMAIL, u.USER_PHONE, p.PROJECT_ID, p.PROJECT_NAME, p.PROJECT_SDATE, p.PROJECT_EDATE FROM &quot;User&quot; u, &quot;Project-User&quot; up, PROJECT p WHERE u.USER_ID = up.USER_ID AND up.PROJECT_ID = p.PROJECT_ID AND (u.USER_ID = :user_id) ORDER BY u.USER_ID, p.PROJECT_ID">
                <SelectParameters>
                    <asp:ControlParameter ControlID="DropDownList1" Name="user_id" PropertyName="SelectedValue" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:GridView ID="GridView1" CssClass="table table-hover table-bordered" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:BoundField DataField="USER_ID" HeaderText="USER_ID" SortExpression="USER_ID" />
                    <asp:BoundField DataField="USER_NAME" HeaderText="USER_NAME" SortExpression="USER_NAME" />
                    <asp:BoundField DataField="USER_EMAIL" HeaderText="USER_EMAIL" SortExpression="USER_EMAIL" />
                    <asp:BoundField DataField="USER_PHONE" HeaderText="USER_PHONE" SortExpression="USER_PHONE" />
                    <asp:BoundField DataField="PROJECT_ID" HeaderText="PROJECT_ID" SortExpression="PROJECT_ID" />
                    <asp:BoundField DataField="PROJECT_NAME" HeaderText="PROJECT_NAME" SortExpression="PROJECT_NAME" />
                    <asp:BoundField DataField="PROJECT_SDATE" HeaderText="PROJECT_SDATE" SortExpression="PROJECT_SDATE" />
                    <asp:BoundField DataField="PROJECT_EDATE" HeaderText="PROJECT_EDATE" SortExpression="PROJECT_EDATE" />
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
