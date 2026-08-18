import  os
from    dotenv  import  load_dotenv

#Carrega as variaveis do arquivo .env localicado na raiz
load_dotenv()

# Define as variaveis que o robot deve enxegar
USUARIO_PADRAO = os.getenv("USUARIO_PADRAO") 
SENHA_PADRAO = os.getenv("SENHA_PADRAO")
USUARIO_BLOQUEADO = os.getenv("USUARIO_BLOQUEADO")