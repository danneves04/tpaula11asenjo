<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Resultado - Consulta</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Sans:wght@300;400;500&display=swap');
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        :root { --bg:#0f0f0f; --surface:#1a1a1a; --border:#2e2e2e; --accent:#e8c84a; --text:#e8e8e8; --muted:#888; --error:#e84a4a; }
        body { background:var(--bg); color:var(--text); font-family:'DM Sans',sans-serif; min-height:100vh; display:flex; align-items:center; justify-content:center; padding:2rem; }
        .card { background:var(--surface); border:1px solid var(--border); padding:2.5rem; width:100%; max-width:480px; }
        h2 { font-family:'Bebas Neue',sans-serif; font-size:2rem; letter-spacing:0.1em; color:var(--accent); margin-bottom:1.8rem; }
        .err { color:var(--error); font-size:0.95rem; margin-bottom:1.5rem; }
        table { width:100%; border-collapse:collapse; margin-bottom:2rem; }
        td { padding:0.75rem 0; border-bottom:1px solid var(--border); font-size:0.95rem; }
        td:first-child { color:var(--muted); font-size:0.75rem; letter-spacing:0.15em; text-transform:uppercase; width:40%; }
        td:last-child { color:var(--text); font-weight:500; }
        .actions { display:flex; gap:1rem; }
        a { flex:1; display:block; padding:0.8rem; border:2px solid var(--accent); color:var(--accent); text-decoration:none; font-size:0.82rem; letter-spacing:0.12em; text-transform:uppercase; text-align:center; transition:background 0.2s,color 0.2s; }
        a:hover { background:var(--accent); color:var(--bg); }
    </style>
</head>
<body>
<%
    try {
        packProduto.Produto.setCodigo(Integer.parseInt(request.getParameter("codigo")));
        packProduto.ProdutoDAL.consultaProduto();
    } catch(NumberFormatException e) {
        packProduto.Erro.setErro(true);
        packProduto.Erro.setMens("Erro: o código informado não é um número válido.");
    }
%>
    <div class="card">
        <h2>Resultado da Consulta</h2>
        <% if(packProduto.Erro.getErro()) { %>
            <p class="err"><%= packProduto.Erro.getMens() %></p>
        <% } else { %>
            <table>
                <tr><td>Código</td><td><%= packProduto.Produto.getCodigo() %></td></tr>
                <tr><td>Descrição</td><td><%= packProduto.Produto.getDescricao() %></td></tr>
                <tr><td>Fabricante</td><td><%= packProduto.Produto.getFabricante() %></td></tr>
                <tr><td>Quantidade</td><td><%= packProduto.Produto.getQtd() %></td></tr>
                <tr><td>Preço</td><td>R$ <%= String.format("%.2f", packProduto.Produto.getPreco()) %></td></tr>
            </table>
        <% } %>
        <div class="actions">
            <a href="index.html">&#8592; Menu</a>
            <a href="pagConsulta.html">&#128269; Nova consulta</a>
        </div>
    </div>
</body>
</html>
