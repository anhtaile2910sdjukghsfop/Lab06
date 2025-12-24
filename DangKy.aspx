<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="DangKy.aspx.cs" Inherits="Lab06.DangKy" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="row justify-content-center">
        <div class="col-12 col-md-8 col-lg-7">
            <h3 class="mb-3">Đăng ký</h3>

            <asp:Label ID="lblMessage" runat="server" CssClass="d-block" EnableViewState="false" />
            <asp:ValidationSummary ID="vs" runat="server" CssClass="text-danger" />

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Họ tên</label>
                    <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfvHoTen" runat="server" ControlToValidate="txtHoTen" CssClass="text-danger" ErrorMessage="Vui lòng nhập họ tên." Display="Dynamic" />
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Điện thoại</label>
                    <asp:TextBox ID="txtDienThoai" runat="server" CssClass="form-control" />
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label">Địa chỉ</label>
                <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control" />
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" />
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Ngày sinh</label>
                    <asp:TextBox ID="txtNgaySinh" runat="server" CssClass="form-control" TextMode="Date" />
                </div>
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Tên đăng nhập</label>
                    <asp:TextBox ID="txtTenDN" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfvTenDN" runat="server" ControlToValidate="txtTenDN" CssClass="text-danger" ErrorMessage="Vui lòng nhập tên đăng nhập." Display="Dynamic" />
                </div>
                <div class="col-md-6 mb-3">
                    <label class="form-label">Mật khẩu</label>
                    <asp:TextBox ID="txtMatKhau" runat="server" CssClass="form-control" TextMode="Password" />
                    <asp:RequiredFieldValidator ID="rfvMatKhau" runat="server" ControlToValidate="txtMatKhau" CssClass="text-danger" ErrorMessage="Vui lòng nhập mật khẩu." Display="Dynamic" />
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label">Nhập lại mật khẩu</label>
                <asp:TextBox ID="txtMatKhau2" runat="server" CssClass="form-control" TextMode="Password" />
                <asp:CompareValidator ID="cvMatKhau" runat="server" ControlToValidate="txtMatKhau2" ControlToCompare="txtMatKhau" CssClass="text-danger" ErrorMessage="Mật khẩu nhập lại không khớp." Display="Dynamic" />
            </div>

            <div class="d-grid gap-2">
                <asp:Button ID="btnDangKy" runat="server" Text="Đăng ký" CssClass="btn btn-success" OnClick="btnDangKy_Click" />
            </div>

            <div class="mt-3">
                Đã có tài khoản?
                <a href="DangNhap.aspx">Đăng nhập</a>
            </div>
        </div>
    </div>
</asp:Content>
