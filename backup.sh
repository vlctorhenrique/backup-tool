#!/bin/bash
# ============================================
# backup-tool: Faz backup de uma pasta
# Uso: ./backup.sh <pasta_origem> <pasta_destino>
# Exemplo: ./backup.sh ~/documentos ~/backups
# Autor: Victor
# ============================================


# ============================================
# FUNCOES
# ============================================

# Funcao de log — imprime mensagem com horario
log() {
  echo "[$(date +"%H:%M:%S")] $1"
}

# Funcao de erro — imprime mensagem e encerra o script
erro() {
  echo "[ERRO] $1"
  exit 1
}


# ============================================
# VARIAVEIS
# ============================================

ORIGEM="$1"        # primeiro argumento: pasta a fazer backup
DESTINO="$2"       # segundo argumento: onde salvar o backup
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")   # ex: 20260514_213000
NOME_BACKUP="backup_${TIMESTAMP}.tar.gz"  # ex: backup_20260514_213000.tar.gz


# ============================================
# VALIDACOES
# ============================================

# Verifica se os dois argumentos foram passados
if [ -z "$ORIGEM" ] || [ -z "$DESTINO" ]; then
  erro "Uso correto: ./backup.sh <origem> <destino>"
fi

# Verifica se a pasta de origem existe
if [ ! -d "$ORIGEM" ]; then
  erro "Pasta de origem nao encontrada: $ORIGEM"
fi

# Cria a pasta de destino se nao existir
mkdir -p "$DESTINO"


# ============================================
# BACKUP
# ============================================

log "Iniciando backup de: $ORIGEM"
log "Destino: $DESTINO/$NOME_BACKUP"

# Compacta a pasta de origem
tar -czf "$DESTINO/$NOME_BACKUP" "$ORIGEM"

# Verifica se o tar funcionou
if [ $? -eq 0 ]; then
  TAMANHO=$(du -sh "$DESTINO/$NOME_BACKUP" | cut -f1)
  log "Backup concluido com sucesso!"
  log "Arquivo: $NOME_BACKUP"
  log "Tamanho: $TAMANHO"
else
  erro "Falha ao criar o backup!"
fi