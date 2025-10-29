import os
import time
def obtener_datos():
 os.system("bash data.sh > datos.txt")
def generar_html():
 with open("datos.txt") as f:
 data = f.read().splitlines()
 html = f"<html><head><title>Monitor</title></head><body><pre>{os.linesep.join(data)}</pre></ with open("index.html", "w") as f:
 f.write(html)
if __name__ == "__main__":
 while True:
 obtener_datos()
 generar_html()
 time.sleep(5)
