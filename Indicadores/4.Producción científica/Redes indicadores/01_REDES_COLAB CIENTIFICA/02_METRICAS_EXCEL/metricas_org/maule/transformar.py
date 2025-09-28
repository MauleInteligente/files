import pandas as pd

def convertir_csv_a_excel(csv_file, xlsx_file):
    """
    Lee un archivo que parece estar:
    - Envolviendo cada línea en comillas dobles.
    - Separando columnas con tabulaciones (\t).
    - Usando punto (.) como separador decimal.
    - Incluyendo la primera fila como encabezado.
    """
    df = pd.read_csv(
        csv_file,
        sep='\t',         # Usa tabulaciones como separador
        quotechar='"',    # Líneas envueltas en comillas dobles
        decimal='.',      # Ajusta a ',' si de verdad tuvieras comas decimales
        header=0,         # La primera fila es encabezado
        engine='python'   # A veces necesario para combinar quotechar + \t
    )
    
    # Exporta el DataFrame a Excel
    df.to_excel(xlsx_file, index=False)
    print(f"Archivo '{csv_file}' convertido a '{xlsx_file}' exitosamente.")

if __name__ == '__main__':
    # Ajusta los nombres de archivo a los tuyos
    CSV_FILE = "metricas_org_2021.csv"
    XLSX_FILE = "metricas_org_2021.xlsx"
    
    convertir_csv_a_excel(CSV_FILE, XLSX_FILE)
