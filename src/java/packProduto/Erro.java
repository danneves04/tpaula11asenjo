package packProduto;

public class Erro {

    private static boolean erro;
    private static String mens;

    public static boolean getErro() { return erro; }
    public static void setErro(boolean erro) { Erro.erro = erro; }

    public static String getMens() { return mens; }
    public static void setMens(String mens) { Erro.mens = mens; }
}
