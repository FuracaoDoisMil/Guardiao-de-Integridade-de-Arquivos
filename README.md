# Guardiao-de-Integridade-de-Arquivos

## 1. Instalação das dependências

Atualize os pacotes:

```bash
sudo apt update
```

Instale a biblioteca OpenSSL:

```bash
sudo apt install libssl-dev
```

## 2. Compilação

Execute o comando na pasta do projeto:

```bash
g++ guardiao.cpp -o guardiao -lcrypto
```

## 3. Permissão de execução do Shell Script

```bash
chmod +x shell-script.sh
```

## 4. Execução

O programa pode ser executado diretamente:

```bash
./guardiao <operacao> <diretorio>
```

Operações disponíveis:

**Cadastrar:**

```bash
./guardiao cadastrar ./arquivos
```

**Verificar:**

```bash
./guardiao verificar ./arquivos
```

**Identificar alterações:**

```bash
./guardiao identificar ./arquivos
```

## 5. Execução pelo Shell Script

Formato:

```bash
./shell-script.sh <operacao> [diretorio]
```

Exemplos:

**Cadastrar:**

```bash
./shell-script.sh cadastrar ./arquivos
```

**Verificar:**

```bash
./shell-script.sh verificar ./arquivos
```

**Identificar alterações:**

```bash
./shell-script.sh identificar ./arquivos
```

Caso nenhum argumento seja informado, o Shell Script utiliza `cadastrar` como operação padrão e `./arquivos` como diretório padrão.

## 6. Arquivos gerados

- `referencias.txt`: armazena os caminhos e hashes dos arquivos cadastrados.
- `logs/`: diretório onde são armazenados os registros das operações.

## 7. Códigos de retorno

| Código | Significado |
|---|---|
| 0 | Operação concluída sem alterações ou com sucesso |
| 1 | Alterações detectadas |
| 2 | Erro durante a execução |

## 8. Testes

Crie um diretório para os testes:

```bash
mkdir arquivos
```

Crie arquivos de exemplo:

```bash
echo "Primeiro arquivo" > arquivos/teste1.txt
echo "Segundo arquivo" > arquivos/teste2.txt
```

Cadastre os arquivos:

```bash
./shell-script.sh cadastrar ./arquivos
```

Modifique um arquivo:

```bash
echo "Conteúdo modificado" > arquivos/teste1.txt
```

Verifique as alterações:

```bash
./shell-script.sh verificar ./arquivos
```

Crie um arquivo novo:

```bash
echo "Novo arquivo" > arquivos/teste3.txt
```

Verifique novamente:

```bash
./shell-script.sh verificar ./arquivos
```

Remova um arquivo:

```bash
rm arquivos/teste2.txt
```

Execute novamente:

```bash
./shell-script.sh verificar ./arquivos
```
