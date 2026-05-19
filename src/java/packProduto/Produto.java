package packProduto;

public class Produto {

    private static int codigo;
    private static String descricao;
    private static String fabricante;
    private static int qtd;
    private static double preco;

    public static int getCodigo() { return codigo; }
    public static void setCodigo(int codigo) { Produto.codigo = codigo; }

    public static String getDescricao() { return descricao; }
    public static void setDescricao(String descricao) { Produto.descricao = descricao; }

    public static String getFabricante() { return fabricante; }
    public static void setFabricante(String fabricante) { Produto.fabricante = fabricante; }

    public static int getQtd() { return qtd; }
    public static void setQtd(int qtd) { Produto.qtd = qtd; }

    public static double getPreco() { return preco; }
    public static void setPreco(double preco) { Produto.preco = preco; }
}
