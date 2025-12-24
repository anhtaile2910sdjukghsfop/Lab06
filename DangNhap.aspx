<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="DangNhap.aspx.cs" Inherits="Lab06.DangNhap" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="row justify-content-center">
        <div class="col-12 col-md-6 col-lg-5">
            <h3 class="mb-3">Đăng nhập</h3>

            <asp:Label ID="lblMessage" runat="server" CssClass="d-block" EnableViewState="false" />

            <asp:ValidationSummary ID="vs" runat="server" CssClass="text-danger" />

            <div class="mb-3">
                <label class="form-label">Tên đăng nhập</label>
                <asp:TextBox ID="txtTenDN" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvTenDN" runat="server" ControlToValidate="txtTenDN" CssClass="text-danger" ErrorMessage="Vui lòng nhập tên đăng nhập." Display="Dynamic" />
            </div>

            <div class="mb-3">
                <label class="form-label">Mật khẩu</label>
                <asp:TextBox ID="txtMatKhau" runat="server" CssClass="form-control" TextMode="Password" />
                <asp:RequiredFieldValidator ID="rfvMatKhau" runat="server" ControlToValidate="txtMatKhau" CssClass="text-danger" ErrorMessage="Vui lòng nhập mật khẩu." Display="Dynamic" />
            </div>

            <div class="d-grid gap-2">
                <asp:Button ID="btnDangNhap" runat="server" Text="Đăng nhập" CssClass="btn btn-primary" OnClick="btnDangNhap_Click" />
            </div>

            <div class="mt-3">
                Chưa có tài khoản?
                <a href="DangKy.aspx">Đăng ký</a>
            </div>
        </div>
    </div>
</asp:Content>
