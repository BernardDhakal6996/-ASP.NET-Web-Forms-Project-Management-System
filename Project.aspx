<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Project.aspx.cs" Inherits="COURSEWORK.Project" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Project Management</title>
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

        .table {
            width: 100%;
            margin-bottom: 20px;
            border: 1px solid #ddd;
            border-radius: 5px;
            background-color: #fff;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .table th, .table td {
            padding: 12px;
            text-align: center;
            vertical-align: middle;
        }

        .table th {
            background-color: #f8f9fa;
            font-weight: bold;
            border-top-left-radius: 5px;
            border-top-right-radius: 5px;
        }

        .table tbody tr:hover {
            background-color: #f1f1f1;
            cursor: pointer;
        }

        .form-inline input {
            margin-top: 10px;
        }

        .form-inline .btn {
            margin-top: 10px;
        }

        .formview {
            margin-top: 20px;
        }

        .formview input[type="text"], .formview input[type="date"] {
            border-radius: 5px;
            border: 1px solid #ddd;
            padding: 10px;
            width: 100%;
        }

        .formview input[type="text"]:focus, .formview input[type="date"]:focus {
            border-color: #007bff;
            box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
        }

        .formview .btn {
            margin-top: 10px;
            padding: 10px 20px;
            border-radius: 5px;
            background-color: #007bff;
            color: white;
            border: none;
        }

        .formview .btn:hover {
            background-color: #0056b3;
        }

        /* Add custom margin to buttons */
        .formview .btn + .btn {
            margin-left: 10px;
        }

        .new-button {
            margin-top: 20px;
            text-align: center;
        }
    </style>
</head>

<body>

    <!-- Navbar -->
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
            <!-- GridView Table -->
            <asp:GridView ID="GridView1" CssClass="table" runat="server" AutoGenerateColumns="False" DataKeyNames="PROJECT_ID" DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                    <asp:BoundField DataField="PROJECT_ID" HeaderText="PROJECT_ID" SortExpression="PROJECT_ID" ReadOnly="True" />
                    <asp:BoundField DataField="PROJECT_NAME" HeaderText="PROJECT_NAME" SortExpression="PROJECT_NAME" />
                    <asp:BoundField DataField="PROJECT_SDATE" HeaderText="PROJECT_SDATE" SortExpression="PROJECT_SDATE" />
                    <asp:BoundField DataField="PROJECT_EDATE" HeaderText="PROJECT_EDATE" SortExpression="PROJECT_EDATE" />
                    <asp:BoundField DataField="STATUS" HeaderText="STATUS" SortExpression="STATUS" />
                </Columns>
            </asp:GridView>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;PROJECT&quot; WHERE &quot;PROJECT_ID&quot; = :PROJECT_ID" InsertCommand="INSERT INTO &quot;PROJECT&quot; (&quot;PROJECT_ID&quot;, &quot;PROJECT_NAME&quot;, &quot;PROJECT_SDATE&quot;, &quot;PROJECT_EDATE&quot;, &quot;STATUS&quot;) VALUES (:PROJECT_ID, :PROJECT_NAME, :PROJECT_SDATE, :PROJECT_EDATE, :STATUS)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;PROJECT_ID&quot;, &quot;PROJECT_NAME&quot;, &quot;PROJECT_SDATE&quot;, &quot;PROJECT_EDATE&quot;, &quot;STATUS&quot; FROM &quot;PROJECT&quot;" UpdateCommand="UPDATE &quot;PROJECT&quot; SET &quot;PROJECT_NAME&quot; = :PROJECT_NAME, &quot;PROJECT_SDATE&quot; = :PROJECT_SDATE, &quot;PROJECT_EDATE&quot; = :PROJECT_EDATE, &quot;STATUS&quot; = :STATUS WHERE &quot;PROJECT_ID&quot; = :PROJECT_ID">
                <DeleteParameters>
                    <asp:Parameter Name="PROJECT_ID" Type="Decimal" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="PROJECT_ID" Type="Decimal" />
                    <asp:Parameter Name="PROJECT_NAME" Type="String" />
                    <asp:Parameter Name="PROJECT_SDATE" Type="DateTime" />
                    <asp:Parameter Name="PROJECT_EDATE" Type="DateTime" />
                    <asp:Parameter Name="STATUS" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="PROJECT_NAME" Type="String" />
                    <asp:Parameter Name="PROJECT_SDATE" Type="DateTime" />
                    <asp:Parameter Name="PROJECT_EDATE" Type="DateTime" />
                    <asp:Parameter Name="STATUS" Type="String" />
                    <asp:Parameter Name="PROJECT_ID" Type="Decimal" />
                </UpdateParameters>
            </asp:SqlDataSource>

            <!-- Form View for Insert/Update -->
            <asp:FormView ID="FormView1" runat="server" DataKeyNames="PROJECT_ID" DataSourceID="SqlDataSource1">
                <EditItemTemplate>
                    <div class="formview">
                        <label for="PROJECT_IDLabel1">PROJECT_ID:</label>
                        <asp:Label ID="PROJECT_IDLabel1" runat="server" Text='<%# Eval("PROJECT_ID") %>' />
                        <br />
                        <label for="PROJECT_NAMETextBox">PROJECT_NAME:</label>
                        <asp:TextBox ID="PROJECT_NAMETextBox" runat="server" Text='<%# Bind("PROJECT_NAME") %>' />
                        <br />
                        <label for="PROJECT_SDATETextBox">PROJECT_SDATE:</label>
                        <asp:TextBox ID="PROJECT_SDATETextBox" runat="server" Text='<%# Bind("PROJECT_SDATE") %>' />
                        <br />
                        <label for="PROJECT_EDATETextBox">PROJECT_EDATE:</label>
                        <asp:TextBox ID="PROJECT_EDATETextBox" runat="server" Text='<%# Bind("PROJECT_EDATE") %>' />
                        <br />
                        <label for="STATUSTextBox">STATUS:</label>
                        <asp:TextBox ID="STATUSTextBox" runat="server" Text='<%# Bind("STATUS") %>' />
                        <br />
                        <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" CssClass="btn btn-primary" />
                        &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                    </div>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <div class="formview">
                        <label for="PROJECT_IDTextBox">PROJECT_ID:</label>
                        <asp:TextBox ID="PROJECT_IDTextBox" runat="server" Text='<%# Bind("PROJECT_ID") %>' />
                        <br />
                        <label for="PROJECT_NAMETextBox">PROJECT_NAME:</label>
                        <asp:TextBox ID="PROJECT_NAMETextBox" runat="server" Text='<%# Bind("PROJECT_NAME") %>' />
                        <br />
                        <label for="PROJECT_SDATETextBox">PROJECT_SDATE:</label>
                        <asp:TextBox ID="PROJECT_SDATETextBox" runat="server" Text='<%# Bind("PROJECT_SDATE") %>' />
                        <br />
                        <label for="PROJECT_EDATETextBox">PROJECT_EDATE:</label>
                        <asp:TextBox ID="PROJECT_EDATETextBox" runat="server" Text='<%# Bind("PROJECT_EDATE") %>' />
                        <br />
                        <label for="STATUSTextBox">STATUS:</label>
                        <asp:TextBox ID="STATUSTextBox" runat="server" Text='<%# Bind("STATUS") %>' />
                        <br />
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" CssClass="btn btn-success" />
                        &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-danger" />
                    </div>
                </InsertItemTemplate>
                <ItemTemplate>
                    <div class="new-button">
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="New" CssClass="btn btn-warning" />
                    </div>
                </ItemTemplate>
            </asp:FormView>
        </div>
    </form>
</body>
</html>
