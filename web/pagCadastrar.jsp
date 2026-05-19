<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Resultado - Cadastro</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Sans:wght@300;400;500&display=swap');
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        :root { --bg:#0f0f0f; --surface:#1a1a1a; --border:#2e2e2e; --accent:#e8c84a; --text:#e8e8e8; --muted:#888; --error:#e84a4a; --ok:#4ae87a; }
        body { background:var(--bg); color:var(--text); font-family:'DM Sans',sans-serif; min-height:100vh; display:flex; align-items:center; justify-content:center; padding:2rem; }
        .card { background:var(--surface); border:1px solid var(--border); padding:2.5rem; width:100%; max-width:480px; text-align:center; }
        h2 { font-family:'Bebas Neue',sans-serif; font-size:2rem; letter-spacing:0.1em; margin-bottom:1rem; }
        .ok  { color:var(--ok); }
        .err { color:var(--error); }
        p { color:var(--muted); margin-bottom:2rem; font-size:0.95rem; }
        a { display:inline-block; margin:0.4rem; padding:0.8rem 2rem; border:2px solid var(--accent); color:var(--accent); text-decoration:none; font-size:0.85rem; letter-spacing:0.12em; text-transform:uppercase; transition:background 0.2s,color 0.2s; }
        a:hover { background:var(--accent); color:var(--bg); }
    </style>
</head>
<body>
<%
    try {
        packProduto.Produto.setCodigo(Integer.parseInt(request.getParameter("codigo")));
        packProduto.Produto.setDescricao(request.getParameter("descricao"));
        packProduto.Produto.setFabricante(request.getParameter("fabricante"));
        packProduto.Produto.setQtd(Integer.parseInt(request.getParameter("qtd")));
        packProduto.Produto.setPreco(Double.parseDouble(request.getParameter("preco")));
        packProduto.ProdutoDAL.insereProduto();
    } catch(NumberFormatException e) {
        packProduto.Erro.setErro(true);
        packProduto.Erro.setMens("Erro: valores numéricos inválidos recebidos.");
    }
%>
    <div class="card">
        <% if(packProduto.Erro.getErro()) { %>
            <h2 class="err">Erro!</h2>
            <p><%= packProduto.Erro.getMens() %></p>
            <a href="pagCadastro.html">&#8592; Tentar novamente</a>
        <% } else { %>
            <h2 class="ok">Sucesso!</h2>
            <p>Produto cadastrado com sucesso.</p>
            <a href="index.html">&#8592; Menu principal</a>
            <a href="pagCadastro.html">+ Novo produto</a>
        <% } %>
    </div>
</body>
</html>
