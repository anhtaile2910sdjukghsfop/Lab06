<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ChiTietSach.aspx.cs" Inherits="Lab06.ChiTietSach" %>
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

        .section-title-blue {
            background: #d9edf6;
            padding: 10px 12px;
            border-radius: 4px;
            font-weight: 600;
            color: #31708e;
            border: 1px solid #bce8f0;
        }

        .book-image {
            width: 100%;
            height: 280px;
            object-fit: contain;
            background: #fff;
        }

        .related-image {
            width: 100%;
            height: 140px;
            object-fit: contain;
            background: #fff;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="section-title mb-3">THÔNG TIN CHI TIẾT</div>

    <asp:HiddenField ID="hidMaSach" runat="server" />

    <asp:SqlDataSource ID="DSSach" runat="server"
        ConnectionString="<%$ ConnectionStrings:BookStoreDBConnectionString %>"
        SelectCommand="SELECT s.MaSach, s.TenSach, s.Dongia, s.Mota, s.AnhBia, cd.Tenchude, nxb.TenNXB FROM Sach s LEFT JOIN ChuDe cd ON cd.MaCD = s.MaCD LEFT JOIN NhaXuatBan nxb ON nxb.MaNXB = s.MaNXB WHERE s.MaSach = @MaSach">
        <SelectParameters>
            <asp:QueryStringParameter Name="MaSach" QueryStringField="MaSach" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:UpdatePanel ID="upDetail" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <asp:FormView ID="fvSach" runat="server" DataSourceID="DSSach" RenderOuterTable="false" OnDataBound="fvSach_DataBound">
                <ItemTemplate>
                    <div class="card mb-4">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-3 text-center">
                                    <asp:Image ID="imgBia" runat="server" CssClass="book-image" ImageUrl='<%# "Images/" + Eval("AnhBia") %>' AlternateText='<%# Eval("TenSach") %>' />
                                </div>
                                <div class="col-md-9">
                                    <h5 class="mb-2"><%# Eval("TenSach") %></h5>
                                    <div class="mb-1"><span class="text-muted">Chủ đề:</span> <%# Eval("Tenchude") %></div>
                                    <div class="mb-2"><span class="text-muted">Nhà xuất bản:</span> <%# Eval("TenNXB") %></div>
                                    <div class="mb-2"><span class="text-muted">Giá bán:</span> <span class="text-danger fw-bold"><%# Eval("Dongia", "{0:N0}") %> đồng</span></div>
                                    <div class="mb-3" style="white-space: pre-line;"><%# Eval("Mota") %></div>
                                    <asp:Button ID="btnThemVaoGio" runat="server" Text="Thêm vào giỏ" CssClass="btn btn-danger" OnClick="btnThemVaoGio_Click" />
                                    <asp:Label ID="lblThongBao" runat="server" CssClass="ms-3 text-success fw-semibold" />
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:FormView>
        </ContentTemplate>
    </asp:UpdatePanel>

    <div class="section-title-blue mb-3">SÁCH CÙNG CHỦ ĐỀ</div>

    <asp:SqlDataSource ID="DSSachCungCD" runat="server"
        ConnectionString="<%$ ConnectionStrings:BookStoreDBConnectionString %>"
        SelectCommand="SELECT TOP 5 MaSach, TenSach, Dongia, AnhBia FROM Sach WHERE MaCD = (SELECT MaCD FROM Sach WHERE MaSach = @MaSach) AND MaSach <> @MaSach ORDER BY Ngaycapnhat DESC">
        <SelectParameters>
            <asp:QueryStringParameter Name="MaSach" QueryStringField="MaSach" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:DataList ID="dlSachCungCD" runat="server" DataSourceID="DSSachCungCD" RepeatColumns="5" RepeatDirection="Horizontal" CssClass="w-100">
        <ItemStyle Width="20%" VerticalAlign="Top" />
        <ItemTemplate>
            <div class="p-2">
                <div class="card h-100">
                    <div class="p-2 text-center">
                        <a href='<%# "ChiTietSach.aspx?MaSach=" + Eval("MaSach") %>'>
                            <asp:Image ID="imgBia" runat="server" CssClass="related-image" ImageUrl='<%# "Images/" + Eval("AnhBia") %>' AlternateText='<%# Eval("TenSach") %>' />
                        </a>
                    </div>
                    <div class="card-body pt-0">
                        <a class="text-decoration-none" style="font-size: 12px" href='<%# "ChiTietSach.aspx?MaSach=" + Eval("MaSach") %>'>
                            <%# Eval("TenSach") %>
                        </a>
                    </div>
                    <div class="card-footer" style="font-size: 12px">
                        <span class="text-danger fw-bold"><%# Eval("Dongia", "{0:N0}") %> đ</span>
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:DataList>
</asp:Content>
