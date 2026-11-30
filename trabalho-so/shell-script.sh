#!/bin/bash

# Define a operação e o diretório padrão
OPERACAO=${1:-"cadastrar"}
DIRETORIO_ALVO=${2:-"./arquivos"}

# Verifica se o diretório existe
if [ ! -d "$DIRETORIO_ALVO" ]; then
    echo "Erro: o caminho informado não existe ou não é um diretório."
    exit 2
fi

case "$OPERACAO" in

    cadastrar)
        echo "Iniciando o cadastro dos arquivos no diretório: $DIRETORIO_ALVO"

        ./guardiao cadastrar "$DIRETORIO_ALVO"
        codigo_de_saida=$?

        case "$codigo_de_saida" in
            0)
                echo "Cadastro concluído com sucesso."
                ;;
            *)
                echo "Erro durante o cadastro."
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

    identificar)
        echo "Iniciando identificação de alterações no diretório: $DIRETORIO_ALVO"

        ./guardiao identificar "$DIRETORIO_ALVO"
        codigo_de_saida=$?

        case "$codigo_de_saida" in
            0)
                echo "Identificação concluída com sucesso."
                ;;
            *)
                echo "Erro durante a identificação."
                exit 2
                ;;
        esac
        ;;

    *)
        echo "Operação inválida."
        echo "Utilize: ./guardiao.sh <cadastrar|verificar|identificar> [diretorio]"
        exit 2
        ;;
esac
