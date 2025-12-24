<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="SachTheoChuDe.aspx.cs" Inherits="Lab06.SachTheoChuDe" %>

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

        .book-image {
            width: 100%;
            height: 260px;
            object-fit: contain;
            background: #fff;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:SqlDataSource ID="DSChuDeTen" runat="server"
        ConnectionString="<%$ ConnectionStrings:BookStoreDBConnectionString %>"
        SelectCommand="SELECT [Tenchude] FROM [ChuDe] WHERE [MaCD] = @MaCD">
        <SelectParameters>
            <asp:QueryStringParameter Name="MaCD" QueryStringField="MaCD" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:FormView ID="fvChuDe" runat="server" DataSourceID="DSChuDeTen" RenderOuterTable="false">
        <ItemTemplate>
            <div class="section-title mb-3">SÁCH <%# Eval("Tenchude") %></div>
        </ItemTemplate>
    </asp:FormView>

    <asp:SqlDataSource ID="DSSachTheoCD" runat="server"
        ConnectionString="<%$ ConnectionStrings:BookStoreDBConnectionString %>"
        SelectCommand="SELECT [MaSach], [TenSach], [Dongia], [AnhBia] FROM [Sach] WHERE ([MaCD] = @MaCD) ORDER BY [TenSach]">
        <SelectParameters>
            <asp:QueryStringParameter Name="MaCD" QueryStringField="MaCD" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:ListView ID="lvSach" runat="server" DataSourceID="DSSachTheoCD">
        <LayoutTemplate>
            <div class="row">
                <asp:PlaceHolder ID="itemPlaceholder" runat="server" />
            </div>
            <div class="d-flex justify-content-center mt-3">
                <asp:DataPager ID="dpSach" runat="server" PageSize="6">
                    <Fields>
                        <asp:NumericPagerField ButtonType="Link" NumericButtonCssClass="page-link" CurrentPageLabelCssClass="page-link active" NextPageText=">" PreviousPageText="<" />
                    </Fields>
                </asp:DataPager>
            </div>
        </LayoutTemplate>
        <ItemTemplate>
            <div class="col-md-4 mb-3">
                <div class="card h-100">
                    <div class="p-3 text-center">
                        <a href='<%# "ChiTietSach.aspx?MaSach=" + Eval("MaSach") %>'>
                            <asp:Image ID="imgBia" runat="server" CssClass="book-image" ImageUrl='<%# "Images/" + Eval("AnhBia") %>' AlternateText='<%# Eval("TenSach") %>' />
                        </a>
                    </div>
                    <div class="card-body pt-0">
                        <a class="fw-semibold text-decoration-none" href='<%# "ChiTietSach.aspx?MaSach=" + Eval("MaSach") %>'>
                            <%# Eval("TenSach") %>
                        </a>
                    </div>
                    <div class="card-footer d-flex justify-content-between align-items-center">
                        <div>
                            Giá bán: <span class="text-danger fw-bold"><%# Eval("Dongia", "{0:N0}") %> đồng</span>
                        </div>
                        <a class="btn btn-success btn-sm" href='<%# "ChiTietSach.aspx?MaSach=" + Eval("MaSach") %>'>Chi tiết</a>
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:ListView>
</asp:Content>
