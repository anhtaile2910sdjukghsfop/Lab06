<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Lab06.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .section-title {
            background: #dff0c2;
            padding: 10px 12px;
            border-radius: 4px;
            font-weight: 600;
            color: #2f6b2e;
            border: 1px solid #c9e2c0;
        }

        .book-card {
            border: 1px solid #ddd;
            border-radius: 4px;
            overflow: hidden;
            background: #fff;
        }

        .book-image {
            width: 100%;
            height: 260px;
            object-fit: contain;
            background: #fff;
        }

        .book-title {
            display: block;
            min-height: 44px;
            color: #0d6dfc;
            text-decoration: none;
            font-weight: 600;
        }

        .book-title:hover {
            text-decoration: underline;
        }

        .book-footer {
            background: #f7f7f6;
            border-top: 1px solid #ddd;
            padding: 10px 12px;
        }

        .book-price {
            color: #d9534e;
            font-weight: 700;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="section-title mb-3">SÁCH MỚI</div>

    <asp:SqlDataSource ID="DSSachMoi" runat="server"
        ConnectionString="<%$ ConnectionStrings:BookStoreDBConnectionString %>"
        SelectCommand="SELECT TOP 6 [MaSach], [TenSach], [Dongia], [AnhBia] FROM [Sach] ORDER BY [Ngaycapnhat] DESC">
    </asp:SqlDataSource>

    <asp:DataList ID="dlSachMoi" runat="server" DataSourceID="DSSachMoi" RepeatColumns="3" RepeatDirection="Horizontal" CssClass="w-100">
        <ItemStyle Width="33%" VerticalAlign="Top" />
        <ItemTemplate>
            <div class="p-2">
                <div class="book-card">
                    <div class="p-3 text-center">
                        <a href='<%# "ChiTietSach.aspx?MaSach=" + Eval("MaSach") %>'>
                            <asp:Image ID="imgBia" runat="server" CssClass="book-image" ImageUrl='<%# "Images/" + Eval("AnhBia") %>' AlternateText='<%# Eval("TenSach") %>' />
                        </a>
                    </div>
                    <div class="px-3 pb-2">
                        <a class="book-title" href='<%# "ChiTietSach.aspx?MaSach=" + Eval("MaSach") %>'>
                            <%# Eval("TenSach") %>
                        </a>
                    </div>
                    <div class="book-footer d-flex align-items-center justify-content-between">
                        <div>
                            Giá bán: <span class="book-price"><%# Eval("Dongia", "{0:N0}") %> đồng</span>
                        </div>
                        <a class="btn btn-success btn-sm" href='<%# "ChiTietSach.aspx?MaSach=" + Eval("MaSach") %>'>Chi tiết</a>
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:DataList>
</asp:Content>
