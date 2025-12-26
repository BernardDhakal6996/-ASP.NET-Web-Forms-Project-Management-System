<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Resource.aspx.cs" Inherits="COURSEWORK.Resource" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Resource Management</title>
    <link href="/content/bootstrap.min.css" rel="stylesheet" />
    <style>
        .table {
            margin-top: 30px;
            border: 1px solid #dee2e6;
            border-radius: 0.5rem;
            background-color: #fff;
            box-shadow: 0 0 8px rgba(0, 0, 0, 0.03);
        }

        .table th {
            background-color: #007bff;
            color: white;
            text-align: center;
        }

        .table td {
            text-align: center;
            vertical-align: middle;
        }

        .btn {
            border-radius: 20px;
            padding: 6px 14px;
            margin: 4px;
            font-weight: 500;
            font-size: 0.9rem;
        }

        .form-control {
            margin-bottom: 10px;
            border-radius: 0.375rem;
        }

        a[id*="GridView1_EditButton"] {
            background-color: #28a745;
            color: white;
            text-decoration: none;
            padding: 6px 14px;
            border-radius: 20px;
            margin-right: 4px;
        }

        a[id*="GridView1_DeleteButton"] {
            background-color: #dc3545;
            color: white;
            text-decoration: none;
            padding: 6px 14px;
            border-radius: 20px;
        }

        a[id*="GridView1_EditButton"]:hover {
            background-color: #218838;
        }

        a[id*="GridView1_DeleteButton"]:hover {
            background-color: #c82333;
        }

        .navbar-brand {
            font-weight: bold;
        }

        .form-section {
            margin-top: 20px;
        }

        label {
            font-weight: 500;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <a class="navbar-brand" href="#">Project Manager</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav mr-auto">
                <li class="nav-item"><a class="nav-link" href="Dashboard.aspx">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="USERVIEW.aspx">User & Project View</a></li>
                <li class="nav-item"><a class="nav-link" href="Users.aspx">Users</a></li>
                <li class="nav-item"><a class="nav-link" href="Project.aspx">Projects</a></li>
                <li class="nav-item"><a class="nav-link" href="Top 3.aspx">Top Performers</a></li>
                <li class="nav-item"><a class="nav-link" href="Subtask and User view.aspx">Subtasks</a></li>
                <li class="nav-item active"><a class="nav-link" href="#">Resources</a></li>
            </ul>
        </div>
    </nav>

    <form id="form1" runat="server" class="container mt-4">
        <!-- GridView -->
        <asp:GridView ID="GridView1" runat="server" CssClass="table table-hover"
            AutoGenerateColumns="False" DataKeyNames="RESOURCE_ID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                <asp:BoundField DataField="RESOURCE_ID" HeaderText="RESOURCE_ID" ReadOnly="True" />
                <asp:BoundField DataField="RESOURCE_NAME" HeaderText="RESOURCE_NAME" />
                <asp:BoundField DataField="TASK_ID" HeaderText="TASK_ID" />
                <asp:BoundField DataField="RESOURCE_TYPE" HeaderText="RESOURCE_TYPE" />
            </Columns>
        </asp:GridView>

        <!-- FormView -->
        <asp:FormView ID="FormView1" runat="server" DataKeyNames="RESOURCE_ID" DataSourceID="SqlDataSource1">
            <EditItemTemplate>
                <label>RESOURCE_ID:</label><br />
                <asp:Label ID="RESOURCE_IDLabel1" runat="server" Text='<%# Eval("RESOURCE_ID") %>' CssClass="form-control" /><br />
                <label>RESOURCE_NAME:</label><br />
                <asp:TextBox ID="RESOURCE_NAMETextBox" runat="server" Text='<%# Bind("RESOURCE_NAME") %>' CssClass="form-control" /><br />
                <label>TASK_ID:</label><br />
                <asp:TextBox ID="TASK_IDTextBox" runat="server" Text='<%# Bind("TASK_ID") %>' CssClass="form-control" /><br />
                <label>RESOURCE_TYPE:</label><br />
                <asp:TextBox ID="RESOURCE_TYPETextBox" runat="server" Text='<%# Bind("RESOURCE_TYPE") %>' CssClass="form-control" /><br />
                <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update" Text="Update" CssClass="btn btn-success" />
                <asp:LinkButton ID="UpdateCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
            </EditItemTemplate>

            <InsertItemTemplate>
                <label>RESOURCE_ID:</label><br />
                <asp:TextBox ID="RESOURCE_IDTextBox" runat="server" Text='<%# Bind("RESOURCE_ID") %>' CssClass="form-control" /><br />
                <label>RESOURCE_NAME:</label><br />
                <asp:TextBox ID="RESOURCE_NAMETextBox" runat="server" Text='<%# Bind("RESOURCE_NAME") %>' CssClass="form-control" /><br />
                <label>TASK_ID:</label><br />
                <asp:TextBox ID="TASK_IDTextBox" runat="server" Text='<%# Bind("TASK_ID") %>' CssClass="form-control" /><br />
                <label>RESOURCE_TYPE:</label><br />
                <asp:TextBox ID="RESOURCE_TYPETextBox" runat="server" Text='<%# Bind("RESOURCE_TYPE") %>' CssClass="form-control" /><br />
                <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Insert" CssClass="btn btn-primary" />
                <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-danger" />
            </InsertItemTemplate>

            <ItemTemplate>
                <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="New" CssClass="btn btn-info" />
            </ItemTemplate>
        </asp:FormView>

        <!-- SqlDataSource -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand='SELECT "RESOURCE_ID", "RESOURCE_NAME", "TASK_ID", "RESOURCE_TYPE" FROM "Resource"'
            InsertCommand='INSERT INTO "Resource" ("RESOURCE_ID", "RESOURCE_NAME", "TASK_ID", "RESOURCE_TYPE") VALUES (:RESOURCE_ID, :RESOURCE_NAME, :TASK_ID, :RESOURCE_TYPE)'
            UpdateCommand='UPDATE "Resource" SET "RESOURCE_NAME" = :RESOURCE_NAME, "TASK_ID" = :TASK_ID, "RESOURCE_TYPE" = :RESOURCE_TYPE WHERE "RESOURCE_ID" = :RESOURCE_ID'
            DeleteCommand='DELETE FROM "Resource" WHERE "RESOURCE_ID" = :RESOURCE_ID'>
            <InsertParameters>
                <asp:Parameter Name="RESOURCE_ID" Type="Decimal" />
                <asp:Parameter Name="RESOURCE_NAME" Type="String" />
                <asp:Parameter Name="TASK_ID" Type="Decimal" />
                <asp:Parameter Name="RESOURCE_TYPE" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="RESOURCE_NAME" Type="String" />
                <asp:Parameter Name="TASK_ID" Type="Decimal" />
                <asp:Parameter Name="RESOURCE_TYPE" Type="String" />
                <asp:Parameter Name="RESOURCE_ID" Type="Decimal" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="RESOURCE_ID" Type="Decimal" />
            </DeleteParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
