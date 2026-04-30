<%@ Page Title="" Language="C#" MasterPageFile="~/presentation/default.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WEB460_Week1_GENNAT.index" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="pageImage" runat="server">
    <asp:Image ID="Image1" runat="server" Image1="~/presentation/images/smiley.png" CssClass="img-fluid"/>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="PageInformation" runat="server">
    <h1>Welcome to my ASPX Project!</h1>
        <p>This page was used for educational purposes</p>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="mainContent" runat="server">
    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pellentesque facilisis, felis sed lobortis sagittis, sapien ipsum semper ante, quis commodo metus ligula in elit. Duis sed arcu accumsan, sagittis odio at, dignissim quam. Donec ut dapibus massa. Pellentesque ac risus turpis. Pellentesque nec molestie odio. Fusce commodo diam massa, eu ultricies diam cursus a. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Maecenas ultricies sit amet nunc blandit euismod. Nunc quis enim ut massa egestas ullamcorper. Duis tristique sed est vel cursus. Etiam ac mollis nisl, in dictum urna. Sed luctus, felis in convallis tempus, augue enim mollis tellus, sit amet blandit diam ipsum ac enim. Suspendisse nunc massa, tempor a semper quis, porta id metus.</p>
    <p class="highlight"> Thank you for visiting this page</p>
    <span class="signature">Dean Gennat</span><br />
    Grad of Devry
</asp:Content>
