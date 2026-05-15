# 🗂️ Backup Tool

Script em Shell que faz backup de uma pasta, compactando tudo em `.tar.gz` com timestamp no nome.

## 🚀 Como usar

./backup.sh <pasta_origem> <pasta_destino>

## Exemplo

./backup.sh ~/documentos ~/backups

Vai gerar um arquivo como:

backup_20260514_213000.tar.gz

## 📚 O que o script pratica

| Conceito | Uso |
|----------|-----|
| Funções | log() e erro() |
| date | timestamp no nome do arquivo |
| tar | compactação dos arquivos |
| $? | verificação de erros |
| du | tamanho do backup gerado |
| Validações | -z, -d, ! |

## 🛠 Tecnologias
- Bash / Shell Script

## Autor
Victor