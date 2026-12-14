<%@ Page Title="Examen" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Examen.aspx.cs" Inherits="Banco.CapaPresentacion.Examen" %>
<asp:Content ID="ContenidoExamen" ContentPlaceHolderID="MainContent" runat="server">
    <div class="panel exam-card">
        <div class="exam-top">
            <div>
                <h1 class="page-heading">Examen</h1>
                <p class="page-subtitle">Selecciona una respuesta y avanza entre las preguntas.</p>
            </div>
            <span class="badge">Variante aleatoria</span>
        </div>
        <asp:Label ID="lblProgreso" runat="server" CssClass="exam-progress" />
        <h2 class="question-text"><asp:Label ID="lblPregunta" runat="server" /></h2>
        <div class="answer-list">
            <asp:RadioButtonList ID="rblRespuestas" runat="server" CssClass="answer-radio-list" RepeatDirection="Vertical" />
        </div>
        <asp:Label ID="lblMensaje" runat="server" CssClass="message message-error" />
        <div class="action-row">
            <asp:Button ID="btnAnterior" runat="server" Text="Anterior" CssClass="button button-secondary" OnClick="btnAnterior_Click" />
            <asp:Button ID="btnSiguiente" runat="server" Text="Siguiente" CssClass="button" OnClick="btnSiguiente_Click" />
        </div>
    </div>
</asp:Content>
