<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="GioHang.aspx.cs" Inherits="Lab06.GioHang" %>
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

        .cart-image {
            width: 80px;
            height: 80px;
            object-fit: contain;
            background: #fff;
        }

        .order-title {
            margin-top: 28px;
            font-size: 22px;
            font-weight: 700;
            text-align: center;
            color: #555;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="section-title mb-3">GIỎ HÀNG</div>

    <asp:Panel ID="pnlEmpty" runat="server" CssClass="alert alert-info" Visible="false">
        Giỏ hàng của bạn đang trống.
    </asp:Panel>

    <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered align-middle"
        DataKeyNames="MaSach" OnRowCommand="gvCart_RowCommand">
        <Columns>
            <asp:TemplateField HeaderText="Ảnh bìa">
                <ItemTemplate>
                    <asp:Image ID="imgBia" runat="server" CssClass="cart-image" ImageUrl='<%# "Images/" + Eval("AnhBia") %>' AlternateText='<%# Eval("TenSach") %>' />
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Tên sách">
                <ItemTemplate>
                    <a href='<%# "ChiTietSach.aspx?MaSach=" + Eval("MaSach") %>' class="text-decoration-none fw-semibold">
                        <%# Eval("TenSach") %>
                    </a>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField HeaderText="Đơn giá" DataField="DonGia" DataFormatString="{0:N0}" HtmlEncode="false" />

            <asp:TemplateField HeaderText="Số lượng">
                <ItemTemplate>
                    <asp:TextBox ID="txtSoLuong" runat="server" Text='<%# Eval("SoLuong") %>' CssClass="form-control" TextMode="Number" />
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField HeaderText="Thành tiền" DataField="ThanhTien" DataFormatString="{0:N0}" HtmlEncode="false" />

            <asp:TemplateField HeaderText="Xóa">
                <ItemTemplate>
                    <asp:LinkButton ID="btnXoa" runat="server" CssClass="btn btn-danger btn-sm" CommandName="DeleteItem" CommandArgument='<%# Eval("MaSach") %>'>
                        Xóa
                    </asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <div class="d-flex justify-content-between align-items-center">
        <div>
            <asp:Button ID="btnCapNhat" runat="server" Text="Cập nhật" CssClass="btn btn-primary" OnClick="btnCapNhat_Click" />
            <asp:Button ID="btnTraToanBo" runat="server" Text="Trả toàn bộ" CssClass="btn btn-warning ms-2" OnClick="btnTraToanBo_Click" />
        </div>
        <div class="fw-bold">
            Tổng tiền: <asp:Label ID="lblTongTien" runat="server" CssClass="text-danger" Text="0" /> đồng
        </div>
    </div>

    <div class="order-title">THÔNG TIN ĐẶT HÀNG</div>

    <div class="card mt-3">
        <div class="card-body">
            <asp:Label ID="lblOrderMessage" runat="server" />

            <div class="row mb-3">
                <div class="col-md-4 text-md-end fw-semibold">Họ tên khách hàng:</div>
                <div class="col-md-5">
                    <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfvHoTen" runat="server" ControlToValidate="txtHoTen" ErrorMessage="*" ForeColor="Red" Display="Dynamic" />
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-4 text-md-end fw-semibold">Địa chỉ:</div>
                <div class="col-md-5">
                    <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfvDiaChi" runat="server" ControlToValidate="txtDiaChi" ErrorMessage="*" ForeColor="Red" Display="Dynamic" />
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-4 text-md-end fw-semibold">Điện thoại:</div>
                <div class="col-md-5">
                    <asp:TextBox ID="txtDienThoai" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="rfvDienThoai" runat="server" ControlToValidate="txtDienThoai" ErrorMessage="*" ForeColor="Red" Display="Dynamic" />
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-4 text-md-end fw-semibold">Ngày đặt hàng:</div>
                <div class="col-md-5">
                    <asp:Label ID="lblNgayDat" runat="server" CssClass="form-control" />
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-4 text-md-end fw-semibold">Ngày giao hàng:</div>
                <div class="col-md-5">
                    <asp:TextBox ID="txtNgayGiao" runat="server" CssClass="form-control" TextMode="Date" />
                    <asp:RequiredFieldValidator ID="rfvNgayGiao" runat="server" ControlToValidate="txtNgayGiao" ErrorMessage="*" ForeColor="Red" Display="Dynamic" />
                </div>
            </div>

            <div class="row">
                <div class="col-md-4"></div>
                <div class="col-md-5">
                    <asp:Button ID="btnDongYDatHang" runat="server" Text="Đồng ý đặt hàng" CssClass="btn btn-primary" OnClick="btnDongYDatHang_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
