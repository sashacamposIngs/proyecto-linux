#!/bin/bash
LOG_DIR="/home/$(whoami)/logs"
LOG_FILE="$LOG_DIR/monitor.log"

CPU_LIMITE=80
RAM_LIMITE=80
DISCO_LIMITE=90

if [ ! -d "$LOG_DIR" ]; then
	mkdir -p "$LOG_DIR" 
fi

FECHA=$(date +"%Y-%m-%d %H:%M:%S")

registrar_alerta() {
	local recurso="$1"
	local uso="$2"
	local proceso="$3"
	local pid="$4"

	{
		echo "[$FECHA]"
		echo "ALERTA: $recurso excedido"
		echo "Uso actual: ${uso}%"
		if [ -n "$proceso" ]; then
			echo "Proceso: $proceso"
			echo "PID: $pid"
		fi
		echo ""
	} >> "$LOG_FILE"
}

CPU_USO=$(LC_ALL=C top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d. -f1)

if [ "$CPU_USO" -ge "$CPU_LIMITE" ]; then
	PROCESO=$(ps -eo comm,%cpu --sort=-%cpu | awk 'NR==2{print $1}')
	PID=$(ps -eo pid,%cpu --sort=-%cpu | awk 'NR==2{print $1}')
	registrar_alerta "CPU" "$CPU_USO" "$PROCESO" "$PID"
fi

RAM_USO=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

if [ "$RAM_USO" -ge "$RAM_LIMITE" ]; then
	PROCESO=$(ps -eo comm,%mem --sort=-%mem | awk 'NR==2{print $1}')
	PID=$(ps -eo pid,%mem --sort=-%mem | awk 'NR==2{print $1}')
	registrar_alerta "RAM" "$RAM_USO" "$PROCESO" "$PID"
fi

DISCO_USO=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$DISCO_USO" -ge "$DISCO_LIMITE" ]; then
	registrar_alerta "Disco" "$DISCO_USO" "" ""
fi

exit 0
