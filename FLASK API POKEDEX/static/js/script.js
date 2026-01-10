document.addEventListener("DOMContentLoaded", function() {
    console.log("Sistema Pokédex Iniciado");

    const inputField = document.querySelector('input[name="pokemon_num"]');
    if (inputField) {
        inputField.focus();
    }

    const container = document.querySelector('.pokemon-display');
    const img = document.querySelector('.pokemon-img');

    if (container && img) {

        function imageLoaded() {
            img.classList.add('loaded');
        }

        if (img.complete) {
            imageLoaded();
        } else {
            img.addEventListener('load', imageLoaded);
        }

        container.addEventListener('mousemove', (e) => {
            const { offsetWidth: width, offsetHeight: height } = container;
            const { offsetX: x, offsetY: y } = e;

            const moveX = ((x / width) * 20) - 10;
            const moveY = ((y / height) * 20) - 10;

            img.style.transform = `scale(1.15) rotateY(${moveX}deg) rotateX(${-moveY}deg)`;
            
            img.style.animation = 'none';
        });

        container.addEventListener('mouseleave', () => {
            img.style.transform = `scale(1.15) rotateY(0deg) rotateX(0deg)`;
            img.style.animation = 'float 3s ease-in-out infinite';
        });
    }

    const form = document.querySelector('.search-form');
    const btn = document.querySelector('button');

    if (form && btn) {
        form.addEventListener('submit', () => {
            const originalText = btn.innerText;
            btn.innerText = "CARREGANDO...";
            btn.style.opacity = "0.7";
            btn.style.cursor = "wait";
            
        });
    }
});
