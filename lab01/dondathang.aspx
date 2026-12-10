<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="dondathang.aspx.cs" Inherits="lab01.dondathang" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
            margin-right: 0px;
        }
        .auto-style3 {
            width: 327px;
        }
        .auto-style4 {
            height: 23px;
            width: 327px;
        }
        .auto-style5 {
            width: 327px;
            height: 36px;
        }
        .auto-style6 {
            height: 36px;
            text-align: center;
            width: 346px;
        }
        .auto-style7 {
            height: 23px;
            text-align: center;
            font-size: large;
        }
        .auto-style8 {
            width: 346px;
        }
        .auto-style9 {
            height: 23px;
            width: 346px;
        }
        .auto-style12 {
            color: #66FF66;
            background-color: #FFFFFF;
        }
        .auto-style13 {
            height: 23px;
            width: 327px;
            color: #66FF66;
        }
        .auto-style14 {
            width: 327px;
            text-align: center;
        }
        .auto-style15 {
            height: 29px;
        }
        .auto-style16 {
            color: #CC0099;
            font-size: large;
            background-color: #99FF99;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td colspan="2" style="text-align: center; font-size: xx-large; font-weight: 700; font-style: italic; color: #FF33CC; background-color: #FFFF99">Đơn Đặt Hàng&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">Khách Hàng</td>
                <td class="auto-style8">
                    <asp:TextBox ID="txtKhachHang" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style3">Địa chỉ</td>
                <td class="auto-style8">
                    <asp:TextBox ID="txtDiaChi" runat="server" Width="183px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">Mã Số Thuế</td>
                <td class="auto-style9">
                    <asp:TextBox ID="txtMaSoThue" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style13"><strong>Chọn Các Loại Bánh Sau</strong></td>
                <td class="auto-style9"><strong><span class="auto-style12">Danh sách bánh được đặt</span></strong></td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:DropDownList ID="ddlBanh" runat="server">
                        <asp:ListItem>bánh mỳ</asp:ListItem>
                        <asp:ListItem>bánh đa</asp:ListItem>
                        <asp:ListItem></asp:ListItem>
                        <asp:ListItem>cơm chiên</asp:ListItem>
                        <asp:ListItem>cơm rang dưa bò</asp:ListItem>
                        <asp:ListItem>hủ tiếu bò viên</asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td class="auto-style8">
                    <asp:ListBox ID="lstBanh" runat="server">
                        <asp:ListItem>Bánh mỳ</asp:ListItem>
                        <asp:ListItem>bánh đa</asp:ListItem>
                        <asp:ListItem>cơm chiên</asp:ListItem>
                        <asp:ListItem>cơm ran dưa bò</asp:ListItem>
                        <asp:ListItem>hủ tiếu bò viên</asp:ListItem>
                        <asp:ListItem>đào</asp:ListItem>
                        <asp:ListItem></asp:ListItem>
                    </asp:ListBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">số lượng<asp:TextBox ID="txtSoLuong" runat="server" OnTextChanged="TextBox4_TextChanged"></asp:TextBox>
                </td>
                <td class="auto-style6">
                    <asp:ImageButton ID="btnXoa" runat="server" Height="20px" ImageUrl="~/image/istockphoto-1569064610-612x612.jpg" OnClick="btnXoa_Click" Width="27px" />
                </td>
            </tr>
            <tr>
                <td class="auto-style14">
                    <asp:ImageButton ID="btnThem" runat="server" Height="16px" ImageUrl="~/image/images.png" OnClick="btnThem_Click" Width="34px" />
                </td>
                <td class="auto-style8">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style7" colspan="2"><strong>
                    <asp:Button ID="btnInHoaDon" runat="server" CssClass="auto-style16" OnClick="btnInHoaDon_Click" Text="IN ĐƠN HÀNG" />
                    </strong></td>
            </tr>
        </table>
        <div class="auto-style15">
            <asp:Label ID="lbThongTin" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
