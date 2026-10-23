"""
CONFIGURAÇÕES DO PROJETO
"""

from pathlib import Path

# Diretório raiz do projeto
ROOT_DIR = Path(__file__).resolve().parent

# Diretórios
DATA_DIR = ROOT_DIR / "data"
LOG_DIR = ROOT_DIR / "logs"

# Arquivos de entrada e saída
STATIONS_FILE = DATA_DIR / "weather_stations.csv"
MEASUREMENTS_FILE = DATA_DIR / "measurements.txt"
LOG_FILE = LOG_DIR / "benchmark.log"

# Configurações da geração de dados
NUM_RECORDS = 1_000_000_000
BATCH_SIZE = 10_000

# Faixa de temperatura em graus Celsius
MIN_TEMP = -99.9
MAX_TEMP = 99.9
