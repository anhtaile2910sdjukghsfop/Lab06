using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab06
{
    public partial class Layout : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        private Control TimKiemControl(Control goc, string id)
        {
            if (goc == null)
                return null;

            if (goc.ID == id)
                return goc;

            foreach (Control con in goc.Controls)
            {
                var ketQua = TimKiemControl(con, id);
                if (ketQua != null)
                    return ketQua;
            }

            return null;
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            var lblCart = TimKiemControl(this, "lblCartCount") as Label;
            if (lblCart != null)
            {
                lblCart.Text = GioHangHelper.DemSoLuongSanPham(Session).ToString();
            }

            var phGuest = TimKiemControl(this, "phGuest") as PlaceHolder;
            var phUser = TimKiemControl(this, "phUser") as PlaceHolder;
            var lblUserName = TimKiemControl(this, "lblUserName") as Label;

            bool daDangNhap = Session["MaKH"] != null;
            
            if (phGuest != null)
                phGuest.Visible = !daDangNhap;

            if (phUser != null)
                phUser.Visible = daDangNhap;

            if (daDangNhap && lblUserName != null)
            {
                var hoTen = Session["HoTenKH"];
                lblUserName.Text = hoTen == null ? string.Empty : hoTen.ToString();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Remove("MaKH");
            Session.Remove("HoTenKH");
            Response.Redirect("Default.aspx");
        }
    }
}