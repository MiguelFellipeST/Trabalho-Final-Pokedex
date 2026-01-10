from flask import Flask, render_template, request
import mysql.connector
import webview
import sys
import traceback
import os
import pygame 

pygame.mixer.init()
DIRETORIO_BASE = os.path.dirname(os.path.abspath(__file__))
app = Flask(__name__)

def get_db_connection():
    return mysql.connector.connect(
        host='localhost',
        user='root',
        database='pokedata',
        port=3306 
    )

@app.route('/', methods=['GET'])
def index():
    pokemon_number = request.args.get('pokemon_num')
    pokemon = None
    
    try:
        if pokemon_number:
            conn = get_db_connection()
            cursor = conn.cursor(dictionary=True)
            
            query = """
                SELECT p.nome, p.numero, GROUP_CONCAT(t.nome SEPARATOR '/') AS tipos, p.regiao, p.jogo 
                FROM pokemon p 
                JOIN pokemon_tipo pt ON p.id = pt.pokemon_id 
                JOIN tipo t ON pt.tipo_id = t.id 
                WHERE p.numero = %s 
                GROUP BY p.nome, p.numero, p.regiao, p.jogo
            """
            cursor.execute(query, (pokemon_number,))
            pokemon = cursor.fetchone()
            
            cursor.close()
            conn.close()

            if pokemon:
                try:
                    caminho_som = os.path.join(DIRETORIO_BASE, 'static', 'sounds', 'sound.mp3')  

                    if os.path.exists(caminho_som):
                        pygame.mixer.music.load(caminho_som)
                        pygame.mixer.music.play()
                  
                except Exception as e:
                    print(f"Erro ao tentar tocar som: {e}")

        return render_template('index.html', pokemon=pokemon)

    except Exception as e:
        erro = traceback.format_exc()
        return f"<pre style='color:red; background:black; padding:20px'>{erro}</pre>"

if __name__ == '__main__':
    window = webview.create_window(
        "Pokedex", 
        app, 
        width=1920, 
        height=1280, 
        resizable=True, 
        zoomable=False
    )
    webview.start()