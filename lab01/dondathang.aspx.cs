using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lab01
{
    public partial class dondathang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void TextBox4_TextChanged(object sender, EventArgs e)
        {

        }

        protected void btnThem_Click(object sender, ImageClickEventArgs e)
        {
            string tenbanh = ddlBanh.SelectedItem.Text;
            int soluong = int.Parse(txtSoLuong.Text);
            string kq = string.Format("{0}({1})", tenbanh, soluong);
            lstBanh.Items.Add(new ListItem(kq, (lstBanh.Items.Count + 1).ToString()));
        }

        protected void btnXoa_Click(object sender, ImageClickEventArgs e)
        {
            for (int i = lstBanh.Items.Count - 1; i >= 0; i--)
            {
                if (lstBanh.Items[i].Selected)
                {
                    lstBanh.Items.RemoveAt(i);
                }
            }
        }

        protected void btnInHoaDon_Click(object sender, EventArgs e)
        {
            string kq = "<h2 style='text-align:center'> HOÁ ĐƠN ĐẶT HÀNG </h2>";
            kq += "<div>";
            kq += "Họ tên khách hàng: <i> " + txtKhachHang.Text + "</i> <br> ";
            kq += "Địa chỉ: <i> " + txtDiaChi.Text + "</i><br>";
            kq += "Mã số thuế: <i> " + txtMaSoThue.Text + "</i> <br>";
            kq += "Danh sách bánh được đặt:<br/>";

            kq += "<table border='1'>";
            kq += "<tr><th>Tên bánh</th><th>Số lượng</th></tr>";
            foreach (ListItem item in lstBanh.Items)
            {
                string text = item.Text;
                string ten = text;
                string sl = "";

                int idxOpen = text.LastIndexOf('(');
                int idxClose = text.LastIndexOf(')');
                if (idxOpen > 0 && idxClose > idxOpen)
                {
                    ten = text.Substring(0, idxOpen).Trim();
                    sl = text.Substring(idxOpen + 1, idxClose - idxOpen - 1).Trim();
                }

                kq += "<tr>";
                kq += "<td>" + ten + "</td>";
                kq += "<td>" + sl + "</td>";
                kq += "</tr>";
            }
            kq += "</table>";
            kq += "</div>";

            lbThongTin.Text = kq;
        }
    }
}