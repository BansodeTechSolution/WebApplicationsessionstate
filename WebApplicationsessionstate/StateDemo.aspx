<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StateDemo.aspx.cs" Inherits="WebApplicationsessionstate.StateDemo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>ASP.NET State Management Examples</h2>

            <!-- ViewState -->
            <h3>1. ViewState</h3>
            <asp:Label ID="lblView" runat="server" Text="0"></asp:Label><br />
            <asp:Button ID="btnView" runat="server" Text="Increase (ViewState)" OnClick="btnView_Click" /><br />
            <br />

            <!-- Hidden Field -->
            <h3>2. HiddenField</h3>
            <asp:HiddenField ID="HiddenField1" runat="server" Value="0" />
            <asp:Label ID="lblHidden" runat="server" Text="0"></asp:Label><br />
            <asp:Button ID="btnHidden" runat="server" Text="Increase (HiddenField)" OnClick="btnHidden_Click" /><br />
            <br />

            <!-- Query String -->
            <h3>3. QueryString</h3>
            <asp:TextBox ID="txtQuery" runat="server"></asp:TextBox>
            <asp:Button ID="btnQuery" runat="server" Text="Increase (QueryString)" OnClick="btnQuery_Click" /><br />
            <asp:Label ID="lblQuery" runat="server"></asp:Label><br />
            <br />

            <!-- Session State -->
            <h3>4. Session State</h3>
            <asp:TextBox ID="txtSession" runat="server"></asp:TextBox>
            <asp:Button ID="btnSession" runat="server" Text="Save in Session" OnClick="btnSession_Click" />
            <asp:Label ID="lblSession" runat="server"></asp:Label><br />
            <br />
            <br />

            <!-- Application State -->
            <h3>5. Application State</h3>
            <asp:Label ID="lblApp" runat="server"></asp:Label><br />
            <br />
        </div>
    </form>
</body>
</html>
