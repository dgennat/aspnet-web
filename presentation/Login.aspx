<%@ Page Title=""
    Language="C#"
    MasterPageFile="~/presentation/default.Master"
    AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="WEB460_Week1_GENNAT.presentation.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server" />

<asp:Content ID="Content2" ContentPlaceHolderID="pageImage" runat="server">
    <asp:Image ID="Image2"
        runat="server"
        ImageUrl="~/presentation/images/list.png"
        CssClass="img-fluid" />
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageInformation" runat="server">
    <h2>
        Login
        
    </h2>

    <p>Please use your username and password!</p>

    <asp:Login ID="Login1"
               runat="server"
               Width="400px"
               OnAuthenticate="Login1_Authenticate">
    </asp:Login>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="mainContent" runat="server" />