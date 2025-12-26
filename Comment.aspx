<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Comment.aspx.cs" Inherits="COURSEWORK.Comment" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Comments</title>
    <link href="/content/bootstrap.min.css" rel="stylesheet" />
    <style>
        .table {
            margin-top: 30px;
            border: 1px solid #dee2e6;
            border-radius: 0.5rem;
            overflow: hidden;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.05);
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
            margin: 2px;
        }

        .form-control {
            margin-bottom: 10px;
            width: 100%;
            border-radius: 0.375rem;
        }

        .form-buttons {
            margin-top: 10px;
        }

        a[id*="GridView1_EditButton"],
        a[id*="GridView1_DeleteButton"] {
            display: inline-block;
            padding: 6px 14px;
            margin: 0 4px;
            border-radius: 20px;
            font-weight: 500;
            font-size: 0.9rem;
            text-decoration: none;
            color: white;
        }

        a[id*="GridView1_EditButton"] {
            background-color: #28a745;
        }

        a[id*="GridView1_EditButton"]:hover {
            background-color: #218838;
        }

        a[id*="GridView1_DeleteButton"] {
            background-color: #dc3545;
        }

        a[id*="GridView1_DeleteButton"]:hover {
            background-color: #c82333;
        }

        #FormView1_NewButton,
        #FormView1_InsertButton,
        #FormView1_UpdateButton,
        #FormView1_InsertCancelButton,
        #FormView1_UpdateCancelButton {
            margin-top: 10px;
            margin-right: 5px;
        }
    </style>
</head>
<body>
    <!-- Bootstrap Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <a class="navbar-brand" href="#"></a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav mr-auto">
                <li class="nav-item"><a class="nav-link" href="Dashboard.aspx">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="USERVIEW.aspx">User & Project View</a></li>
                <li class="nav-item"><a class="nav-link" href="Users.aspx">Users</a></li>
                <li class="nav-item"><a class="nav-link" href="Project.aspx">Project</a></li>
                <li class="nav-item"><a class="nav-link" href="Top 3.aspx">Top 3 Performers</a></li>
                <li class="nav-item"><a class="nav-link" href="Subtask and User view.aspx">Subtask & User</a></li>
                <li class="nav-item active"><a class="nav-link" href="#">Comments</a></li>
            </ul>
        </div>
    </nav>

    <form id="form1" runat="server" class="container mt-4">
        <!-- GridView -->
        <asp:GridView ID="GridView1" runat="server" CssClass="table table-striped table-hover"
            AutoGenerateColumns="False" DataKeyNames="COMMENT_ID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                <asp:BoundField DataField="COMMENT_ID" HeaderText="COMMENT_ID" ReadOnly="True" />
                <asp:BoundField DataField="COMMENT_DESC" HeaderText="COMMENT_DESC" />
                <asp:BoundField DataField="COMMENT_DATE" HeaderText="COMMENT_DATE" />
                <asp:BoundField DataField="USER_ID" HeaderText="USER_ID" />
                <asp:BoundField DataField="TASK_ID" HeaderText="TASK_ID" />
            </Columns>
        </asp:GridView>

        <!-- FormView -->
        <asp:FormView ID="FormView1" runat="server" DataKeyNames="COMMENT_ID" DataSourceID="SqlDataSource1">
            <EditItemTemplate>
                <asp:Label Text="COMMENT_ID:" runat="server" /><br />
                <asp:Label ID="COMMENT_IDLabel1" runat="server" Text='<%# Eval("COMMENT_ID") %>' CssClass="form-control" /><br />
                <asp:Label Text="COMMENT_DESC:" runat="server" /><br />
                <asp:TextBox ID="COMMENT_DESCTextBox" runat="server" Text='<%# Bind("COMMENT_DESC") %>' CssClass="form-control" /><br />
                <asp:Label Text="COMMENT_DATE:" runat="server" /><br />
                <asp:TextBox ID="COMMENT_DATETextBox" runat="server" Text='<%# Bind("COMMENT_DATE") %>' CssClass="form-control" /><br />
                <asp:Label Text="USER_ID:" runat="server" /><br />
                <asp:TextBox ID="USER_IDTextBox" runat="server" Text='<%# Bind("USER_ID") %>' CssClass="form-control" /><br />
                <asp:Label Text="TASK_ID:" runat="server" /><br />
                <asp:TextBox ID="TASK_IDTextBox" runat="server" Text='<%# Bind("TASK_ID") %>' CssClass="form-control" /><br />
                <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update" Text="Update" CssClass="btn btn-success" />
                <asp:LinkButton ID="UpdateCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
            </EditItemTemplate>

            <InsertItemTemplate>
                <asp:Label Text="COMMENT_ID:" runat="server" /><br />
                <asp:TextBox ID="COMMENT_IDTextBox" runat="server" Text='<%# Bind("COMMENT_ID") %>' CssClass="form-control" /><br />
                <asp:Label Text="COMMENT_DESC:" runat="server" /><br />
                <asp:TextBox ID="COMMENT_DESCTextBox" runat="server" Text='<%# Bind("COMMENT_DESC") %>' CssClass="form-control" /><br />
                <asp:Label Text="COMMENT_DATE:" runat="server" /><br />
                <asp:TextBox ID="COMMENT_DATETextBox" runat="server" Text='<%# Bind("COMMENT_DATE") %>' CssClass="form-control" /><br />
                <asp:Label Text="USER_ID:" runat="server" /><br />
                <asp:TextBox ID="USER_IDTextBox" runat="server" Text='<%# Bind("USER_ID") %>' CssClass="form-control" /><br />
                <asp:Label Text="TASK_ID:" runat="server" /><br />
                <asp:TextBox ID="TASK_IDTextBox" runat="server" Text='<%# Bind("TASK_ID") %>' CssClass="form-control" /><br />
                <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Insert" CssClass="btn btn-primary" />
                <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-danger" />
            </InsertItemTemplate>

            <ItemTemplate>
                <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="New" CssClass="btn btn-info" />
            </ItemTemplate>
        </asp:FormView>

        <!-- SQL DataSource -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand='SELECT "COMMENT_ID", "COMMENT_DESC", "COMMENT_DATE", "USER_ID", "TASK_ID" FROM "Comment"'
            InsertCommand='INSERT INTO "Comment" ("COMMENT_ID", "COMMENT_DESC", "COMMENT_DATE", "USER_ID", "TASK_ID") VALUES (:COMMENT_ID, :COMMENT_DESC, :COMMENT_DATE, :USER_ID, :TASK_ID)'
            UpdateCommand='UPDATE "Comment" SET "COMMENT_DESC" = :COMMENT_DESC, "COMMENT_DATE" = :COMMENT_DATE, "USER_ID" = :USER_ID, "TASK_ID" = :TASK_ID WHERE "COMMENT_ID" = :COMMENT_ID'
            DeleteCommand='DELETE FROM "Comment" WHERE "COMMENT_ID" = :COMMENT_ID'>
            <InsertParameters>
                <asp:Parameter Name="COMMENT_ID" Type="Decimal" />
                <asp:Parameter Name="COMMENT_DESC" Type="String" />
                <asp:Parameter Name="COMMENT_DATE" Type="DateTime" />
                <asp:Parameter Name="USER_ID" Type="Decimal" />
                <asp:Parameter Name="TASK_ID" Type="Decimal" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="COMMENT_DESC" Type="String" />
                <asp:Parameter Name="COMMENT_DATE" Type="DateTime" />
                <asp:Parameter Name="USER_ID" Type="Decimal" />
                <asp:Parameter Name="TASK_ID" Type="Decimal" />
                <asp:Parameter Name="COMMENT_ID" Type="Decimal" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="COMMENT_ID" Type="Decimal" />
            </DeleteParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
