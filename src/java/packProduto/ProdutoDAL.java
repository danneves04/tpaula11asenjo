package packProduto;

import com.healthmarketscience.jackcess.*;
import java.io.File;

public class ProdutoDAL {

    private static final String DB_PATH = "C:/Users/Danilo/Downloads/prjProduto/prjProduto/BD.mdb";

    public static void insereProduto() {
        try {
            Database db = DatabaseBuilder.open(new File(DB_PATH));
            Table table = db.getTable("TabProduto");

            // Inserção com nomes de coluna explícitos
            table.addRowFromMap(new java.util.LinkedHashMap<String, Object>() {{
                put("codigo",     Produto.getCodigo());
                put("descricao",  Produto.getDescricao());
                put("fabricante", Produto.getFabricante());
                put("qtd",        Produto.getQtd());
                put("preco",      Produto.getPreco());
            }});

            db.close();
            Erro.setErro(false);
            Erro.setMens("");
        } catch (Exception e) {
            Erro.setErro(true);
            Erro.setMens("Erro ao inserir produto: " + e.getMessage());
        }
    }

    public static void consultaProduto() {
        try {
            Database db = DatabaseBuilder.open(new File(DB_PATH));
            Table table = db.getTable("TabProduto");

            boolean encontrou = false;

            for (Row row : table) {
                Object codObj = row.get("codigo");
                if (codObj != null) {
                    int cod = ((Number) codObj).intValue();
                    if (cod == Produto.getCodigo()) {
                        Produto.setDescricao(row.getString("descricao"));
                        Produto.setFabricante(row.getString("fabricante"));
                        Object qtdObj = row.get("qtd");
                        Object precoObj = row.get("preco");
                        Produto.setQtd(qtdObj != null ? ((Number) qtdObj).intValue() : 0);
                        Produto.setPreco(precoObj != null ? ((Number) precoObj).doubleValue() : 0.0);
                        encontrou = true;
                        break;
                    }
                }
            }

            db.close();

            if (encontrou) {
                Erro.setErro(false);
                Erro.setMens("");
            } else {
                Erro.setErro(true);
                Erro.setMens("Produto com código " + Produto.getCodigo() + " não encontrado.");
            }

        } catch (Exception e) {
            Erro.setErro(true);
            Erro.setMens("Erro ao consultar produto: " + e.getMessage());
        }
    }
}
