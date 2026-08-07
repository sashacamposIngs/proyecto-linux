#!/bin/bash
DB_NAME="proyecto_linux"
BACKUP_DIR="/home/$(whoami)/backups"
LOG_FILE="$BACKUP_DIR/backup.log"

FECHA=$(date +"%Y-%m-%d_%H-%M")
ARCHIVO="backup_db_${FECHA}.sql"

if [ ! -d "$BACKUP_DIR" ]; then
	mkdir -p "$BACKUP_DIR"
	echo "[$(date +"%Y-%m-%d %H:%M:%S")] Carpeta de backups creada: $BACKUP_DIR" >> "$LOG_FILE"
fi

sudo mysqldump "$DB_NAME" > "$BACKUP_DIR/$ARCHIVO" 2>> "$LOG_FILE"

if [ $? -eq 0 ]; then 
	gzip "$BACKUP_DIR/$ARCHIVO"
	echo "[$(date +"%Y-%m-%d %H:%M:%S")] Backup exitoso: ${ARCHIVO}.gz" >> "$LOG_FILE"
else 
	echo "[$(date +"%Y-%m-%d %H:%M:%S")] ERROR: Fallo el backup de la base de datos" >> "$LOG_FILE"
	exit 1
fi

find "$BACKUP_DIR" -name "backup_db_*.sql.gz" -mtime +7 -delete

exit 0
