# Pokédex - Trabalho III - Banco de dados I

> 🇺🇸 **English summary**
>
> **Pokédex** is a desktop app that works as a Pokémon catalog on top of a relational database, built for the Database Systems I course. It uses JOIN queries across normalized tables of Pokémon, types, regions and games, shown in a holographic interface with a 3D tilt effect and scan sounds. Front-end design by Miguel Teixeira.
>
> **Tech:** Python · Flask · PyWebView · MySQL · HTML / CSS / JavaScript · Pygame (sound)

## Descrição do Projeto
Este documento apresenta o Trabalho Final da disciplina de Banco de Dados I, feito por Miguel Fellipe de Souza Teixeira, desenvolvido como parte do curso de Engenharia de Computação do Instituto Federal de Minas Gerais de Bambuí (IFMG-Bambuí).

O projeto resultante é uma **Pokédex** simples, sendo uma aplicação desktop que simula um catálogo de monstros da franquia Pokémon. O software foi projetado para aplicar conceitos fundamentais de Banco de Dados Relacional, integrando consultas SQL complexas com uma interface gráfica.

## Demonstração
<div align="center">
  <p>Clique na imagem abaixo para assistir ao vídeo de demonstração:</p>

  <a href="https://www.youtube.com/watch?v=1z4CmBzNnuI">
    <img src="https://img.youtube.com/vi/1z4CmBzNnuI/0.jpg" alt="Demonstração da Pokédex IFMG">
  </a>
</div>

## Funcionalidades Principais
O sistema inclui as seguintes mecânicas e recursos implementados:

* **Consultas Relacionais:** Sistema de busca que utiliza `INNER JOINs` para agrupar e exibir dados dispersos entre tabelas de Pokémons, Tipos, Regiões e Jogos.
* **Interatividade 3D (Tilt):** Mecânica visual onde a imagem do Pokémon rotaciona e segue o movimento do mouse, criando uma ilusão de profundidade e holografia.
* **Feedback Sonoro:** Integração com sistema de áudio que emite sons de "scan" ao realizar uma busca bem-sucedida.

## Arquitetura do Sistema
O código está estruturado em componentes que gerenciam aspectos específicos da aplicação, refletindo o uso do padrão MVC (Model-View-Controller):

### Componentes Principais
* **Main.py:** Ponto de entrada do programa. Gerencia o servidor Flask, estabelece a conexão com o MySQL e encapsula a interface web em uma janela nativa via PyWebView.
* **Banco de Dados (SQL):** Modela a persistência dos dados, contendo tabelas normalizadas (`pokemon`, `tipo`, `regiao`) e suas relações associativas.
* **Style.css:** Gerencia toda a identidade visual, incluindo o layout de "dashboard", importação de fontes pixeladas e a lógica de camadas para o efeito 3D.
* **Script.js:** Controla o comportamento do front-end, realizando os cálculos matemáticos para o efeito de inclinação (tilt) e o carregamento em cascata dos textos.
* **Pygame Mixer:** Módulo integrado ao controlador principal responsável por carregar e executar os arquivos de áudio `.mp3` de forma assíncrona.

## Design
**Toda a reformulação visual e implementação front-end foram desenvolvidas pelo aluno Miguel Teixeira.**

O design visual e conceitual do software foi desenvolvido para simular uma Pokédex rodando em um computador pessoal:

* **Identidade Visual:** Paleta de cores baseada no tipo Fantasma/Psíquico (#A388EE).
* **Tipografia:** Utilização da fonte *Arcade* para remeter diretamente aos textos dos jogos.
* **Layout:** Estrutura horizontal dividida entre "Painel Holográfico" (imagem) e "Terminal de Dados" (informações técnicas).

## Tecnologias Utilizadas
* **Linguagem de Programação:** Python 3.x
* **Banco de Dados:** MySQL (Server XAMPP)
* **Bibliotecas Gráficas e Web:** Flask / PyWebView / HTML5 / CSS3 / JavaScript
* **Áudio:** Pygame Library

## Instalação e Execução
Para rodar este projeto localmente, é necessário ter instalado o **Python 3.x**, o **Git** e o **XAMPP** (ou qualquer servidor MySQL).

### 1. Configuração do Banco de Dados (XAMPP)
1. Abra o painel do **XAMPP** e inicie os serviços **Apache** e **MySQL**.
2. Acesse o **phpMyAdmin** no seu navegador (geralmente em `http://localhost/phpmyadmin`).
3. Crie um novo banco de dados com o nome exato: `pokedata`.
4. Selecione o banco criado, vá na aba **Importar**, escolha o arquivo `pokedata.sql` (localizado na raiz deste projeto) e execute.

### 2. Instalação das Dependências
Abra o terminal na pasta do projeto e execute o comando para instalar as bibliotecas necessárias:

```bash
pip install -r requirements.txt
```

## Autor
* Miguel Fellipe de Souza Teixeira

---
*Trabalho desenvolvido para a disciplina de Banco de Dados I - IFMG Campus Bambuí.*
