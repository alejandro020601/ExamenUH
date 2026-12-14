<%@ Page Title="Usuarios" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Usuarios.aspx.cs" Inherits="Banco.CapaPresentacion.Admin.Usuarios" %>
<asp:Content ID="ContenidoUsuarios" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="page-heading">Usuarios</h1>
    <p class="page-subtitle">Administra credenciales, persona vinculada y rol de acceso.</p>
    <div class="panel">
        <h2>Datos del usuario</h2>
        <asp:HiddenField ID="hfIdUsuario" runat="server" Value="0" />
        <div class="form-grid">
            <div class="form-group"><label>Correo electronico</label><asp:TextBox ID="txtCorreo" runat="server" CssClass="input" MaxLength="120" /></div>
            <div class="form-group"><label>Contrasena</label><asp:TextBox ID="txtClave" runat="server" CssClass="input" TextMode="Password" /><span class="small muted">Al editar, escriba la nueva contrasena del usuario.</span></div>
            <div class="form-group"><label>Persona</label><asp:DropDownList ID="ddlPersona" runat="server" CssClass="select" /></div>
            <div class="form-group"><label>Rol</label><asp:DropDownList ID="ddlRol" runat="server" CssClass="select" /></div>
        </div>
        <div class="form-group"><asp:CheckBox ID="chkActivo" runat="server" Text="Usuario activo" Checked="true" /></div>
        <div class="action-row"><asp:Button ID="btnGuardar" runat="server" Text="Guardar usuario" CssClass="button" OnClick="btnGuardar_Click" /><asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="button button-secondary" OnClick="btnLimpiar_Click" CausesValidation="false" /></div>
        <asp:Label ID="lblMensaje" runat="server" CssClass="message" />
    </div>
    <div class="panel">
        <h2>Usuarios registrados</h2>
        <asp:GridView ID="gvUsuarios" runat="server" AutoGenerateColumns="false" DataKeyNames="IdUsuario,IdRol,IdPersona,Activo" CssClass="data-grid" GridLines="None" OnSelectedIndexChanged="gvUsuarios_SelectedIndexChanged" OnRowDeleting="gvUsuarios_RowDeleting" EmptyDataText="No hay usuarios registrados.">
            <Columns>
                <asp:BoundField DataField="IdUsuario" HeaderText="Codigo" />
                <asp:BoundField DataField="Correo" HeaderText="Correo" />
                <asp:BoundField DataField="Nombre" HeaderText="Persona" />
                <asp:BoundField DataField="Rol" HeaderText="Rol" />
                <asp:BoundField DataField="Activo" HeaderText="Activo" />
                <asp:CommandField ShowSelectButton="true" SelectText="Editar" ShowDeleteButton="true" DeleteText="Eliminar" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
