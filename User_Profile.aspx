<%@ Page Title="" Language="C#" MasterPageFile="~/Items_Master.master" AutoEventWireup="true" CodeFile="User_Profile.aspx.cs" Inherits="User_Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="Form1" runat=server>
  <table style="width: 100%">
        <tr>
            <td style="height: 56px">
                </td>
            <td style="text-align: center; font-size: xx-large; color: #E4E4E4; height: 56px;">
                <h1 style="font-size: large"> User Profile </h1>
                </td>
            <td style="height: 56px">
                </td>
        </tr>
        <tr>
            <td width="33%">
                &nbsp;</td>
            <td>
                
                
            <table class="nav-wrapper">
          <tr>
              <td  colspan="2" 
                  
                  style="color: #738A9C; background-color: #738A9C; text-align: center; height: 80px;">
                  <strong style="color: #3366FF; font-size: x-large; text-align: center">Change 
                  Personal Data</strong></td>
              <td class="style1" style="width: 123px; height: 80px;">
                  </td>
          </tr>
          <tr>
              <td class="style2" colspan="2">
                  <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" 
                      BackColor="White" BorderColor="#E7E7FF" BorderStyle="None" BorderWidth="1px" 
                      CellPadding="3" DataKeyNames="User_Id" 
                      DataSourceID="SqlDataSource1" Height="69px" Width="528px" 
                      onitemupdated="DetailsView1_ItemUpdated" 
                      onmodechanged="DetailsView1_ModeChanged" 
                      onitemupdating="DetailsView1_ItemUpdating1" DefaultMode="Edit" 
                      GridLines="Horizontal" 
                      style="text-align: center; font-size: large; margin-right: 0px">
                      <AlternatingRowStyle BackColor="#F7F7F7" />
                      <EditRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="#F7F7F7" />
                      <Fields>
                          <asp:TemplateField HeaderText="User Number" InsertVisible="False" 
                              SortExpression="User_Id" Visible="False">
                              <EditItemTemplate>
                                  <asp:Label ID="Label1" runat="server" Text='<%# Eval("User_Id") %>'></asp:Label>
                              </EditItemTemplate>
                              <ItemTemplate>
                                  <asp:Label ID="Label1" runat="server" Text='<%# Bind("User_Id") %>'></asp:Label>
                              </ItemTemplate>
                          </asp:TemplateField>
                          <asp:BoundField DataField="U_name" HeaderText="User Name" 
                              SortExpression="U_name" >
                          <ControlStyle Font-Size="Large" Height="40px" Width="300px" />
                          <ItemStyle Height="40px" Width="300px" />
                          </asp:BoundField>
                          <asp:TemplateField HeaderText="Email" SortExpression="Email">
                              <EditItemTemplate>
                                  <asp:TextBox ID="TextBox1" runat="server" Height="40px" 
                                      Text='<%# Bind("Email") %>' Width="300px" style="font-size: large"></asp:TextBox>
                                  <br />
                                  <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                                      ControlToValidate="TextBox1" ErrorMessage="Wrong Email Format" ForeColor="Red" 
                                      ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                              </EditItemTemplate>
                              <InsertItemTemplate>
                                  <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("Email") %>'></asp:TextBox>
                              </InsertItemTemplate>
                              <ItemTemplate>
                                  <asp:Label ID="Label2" runat="server" Text='<%# Bind("Email") %>'></asp:Label>
                              </ItemTemplate>
                          </asp:TemplateField>
                          <asp:BoundField DataField="Pass" HeaderText="Pass" SortExpression="Pass" 
                              Visible="False" />
                          <asp:TemplateField ShowHeader="False">
                              <EditItemTemplate>
                                  <asp:Button ID="Button1" runat="server" CausesValidation="True" 
                                      CommandName="Update" Text="Save" Font-Size="Medium" Height="40px" 
                                      Width="100px" />
                                  &nbsp;<asp:Button ID="Button2" runat="server" CausesValidation="False" 
                                      CommandName="Cancel" Text="Cancel" Font-Size="Medium" Height="40px" 
                                      Width="100px" />
                              </EditItemTemplate>
                              <ItemTemplate>
                                  <asp:Button ID="Button1" runat="server" CausesValidation="False" 
                                      CommandName="Edit" Text="Edit Data" />
                                  &nbsp;
                              </ItemTemplate>
                          </asp:TemplateField>
                      </Fields>
                      <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
                      <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
                      <PagerStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" HorizontalAlign="Right" />
                      <RowStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" />
                  </asp:DetailsView>
              </td>
              <td class="style1" style="width: 123px">
                  </td>
          </tr>
          <tr>
              <td class="style3" style="background-color: #738A9C">
                  &nbsp;</td>
              <td style="width: 116px; background-color: #738A9C">
                  <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                      ConflictDetection="CompareAllValues" 
                      ConnectionString="<%$ ConnectionStrings:DBConnectionString %>" 
                      OldValuesParameterFormatString="original_{0}" 
                      SelectCommand="SELECT * FROM [All_users] WHERE ([User_Id] = @U_Kind)" 
                      
                      
                      
                      
                      UpdateCommand="UPDATE [All_users] SET [Email] = @Email, [U_name] = @U_name WHERE [User_Id] = @original_User_Id ">
                      <SelectParameters>
                          <asp:CookieParameter CookieName="uid" DefaultValue="0" Name="U_Kind" 
                              Type="Int32" />
                      </SelectParameters>
                      <UpdateParameters>
                          <asp:Parameter Name="Email" Type="String" />
                          <asp:Parameter Name="U_name" Type="String" />
                          <asp:Parameter Name="original_User_Id" Type="Int32" />
                      </UpdateParameters>
                  </asp:SqlDataSource>
              </td>
              <td style="width: 123px">
                  &nbsp;</td>
          </tr>
           <tr>
                            <td class="style3" colspan="2" 
                                
                                style="text-align: center; color: #3399FF; font-size: x-large; height: 80px; background-color: #738A9C">
                                <strong style="color: #3366FF">Change PassWord</strong></td>
                            <td class="style34" style="width: 123px; height: 80px">
                                </td>
                        </tr>
                        <tr>
                            <td class="style5" 
                                style="color: #FFFFFF; font-size: large; text-align: right; background-color: #738A9C">
                                Curent Pass</td>
                            <td 
                                
                                style="border-style: solid; border-width: thin; width: 116px; background-color: #738A9C;">
                                <asp:TextBox ID="TextBox6" runat="server"  Font-Size="Medium" 
                                     Width="211px" TextMode="Password"></asp:TextBox>
                            </td>
                            <td class="style34" style="width: 123px">
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style5" 
                                style="color: #FFFFFF; font-size: large; text-align: right; background-color: #738A9C">
                                New Pass</td>
                            <td  
                                
                                style="border-style: solid; border-width: thin; width: 116px; background-color: #738A9C;">
                                <asp:TextBox ID="TextBox7" runat="server"  Font-Size="Medium" 
                                     Width="213px" TextMode="Password"></asp:TextBox>
                            </td>
                            <td class="style34" style="width: 123px">
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style5" 
                                style="color: #FFFFFF; font-size: large; text-align: right; background-color: #738A9C">
                                Confirm new Pass</td>
                            <td  
                                
                                style="border-style: solid; border-width: thin; width: 116px; background-color: #738A9C;">
                                <asp:TextBox ID="TextBox8" runat="server" Font-Size="Medium" 
                                    Width="212px" TextMode="Password"></asp:TextBox>
                                <strong>
                                <asp:CompareValidator ID="CompareValidator1" runat="server" 
                                    ControlToCompare="TextBox7" ControlToValidate="TextBox8" ErrorMessage="Not Match" 
                                    ForeColor="Red"></asp:CompareValidator>
                                </strong>
                            </td>
                            <td class="style34" style="width: 123px">
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style3" style="text-align: center; background-color: #738A9C;" 
                                colspan="2">
                                <asp:Button ID="Button9" runat="server" BackColor="#CCCCCC" CssClass="bt" 
                                    Font-Bold="True" Font-Size="Medium" Height="51px" OnClick="Button9_Click" 
                                    Text="Save New password" Width="311px" />
                            </td>
                            <td valign="top" class="style34" style="width: 123px">
                                &nbsp;</td>
                        </tr>
                        <tr>
                            <td class="style3" style="text-align: center; background-color: #738A9C;" 
                                colspan="2">
                                <asp:Button ID="Button10" runat="server"  OnClientClick="return confirm('Are you sure you want to delete?')"  BackColor="#CCCCCC" CssClass="bt" 
                                    Font-Bold="True" Font-Size="Medium" Height="51px" OnClick="Button10_Click" 
                                    Text="Delete Account" Width="311px" style="background-color: #FF3399" />
                            </td>
                            <td valign="top" class="style34" style="width: 123px">
                                &nbsp;</td>
                        </tr>
      </table>    
                
            </td>
            <td width="25%">
                &nbsp;</td>
        </tr>
    </table>
</form>
</asp:Content>

