OPERACAO=${1:-"cadastrar"}
DIRETORIO_ALVO=${2:-"./arquivos"}

if [ ! -d "$DIRETORIO_ALVO" ]; then
    echo "Erro: o diretório $DIRETORIO_ALVO não existe."
    exit 2
fi

case "$OPERACAO" in
    cadastrar)
        echo "Iniciando a varredura no diretório: $DIRETORIO_ALVO"

        ./guardiao cadastrar "$DIRETORIO_ALVO"

        codigo_de_saida=$?

        case "$codigo_de_saida" in
            0)
                echo "Varredura concluída com sucesso."
                ;;
            *)
                echo "Erro: Ocorreu um problema na execução."
                exit 2
                ;;
        esac
        ;;

    verificar)
        echo "Iniciando verificação de integridade no diretório: $DIRETORIO_ALVO"

        ./guardiao verificar "$DIRETORIO_ALVO"

        codigo_de_saida=$?

        case "$codigo_de_saida" in
            0)
                echo "Nenhuma alteração detectada."
                ;;
            1)
                echo "Atenção: alterações detectadas."
                exit 1
                ;;
            *)
                echo "Erro durante a verificação."
                exit 2
                ;;
        esac
        ;;

    *)
        echo "Operação inválida. Use: ./guardiao.sh <cadastrar|verificar> [diretorio]"
        exit 2
        ;;
esac