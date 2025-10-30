// Script para manipular o DOM e salvar em um arquivo com nome aleatório

// Função para gerar um nome de arquivo aleatório
function generateRandomFileName(extension = 'txt') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const maxLength = 10;
    
    for (let i = 0; i < maxLength; i++) {
        result += characters.charAt(Math.floor(Math.random() * characters.length));
    }
    
    return result + '.' + extension;
}

// Função para alterar o texto de um elemento
function changeElementText(selector, newText) {
    const element = document.querySelector(selector);
    if (element) {
        element.textContent = newText;
        return true;
    } else {
        console.error(`Elemento com seletor "${selector}" não encontrado.`);
        return false;
    }
}

// Função para salvar conteúdo em arquivo com nome aleatório
function saveToFileWithRandomName(content, extension = 'txt') {
    const randomFileName = generateRandomFileName(extension);
    
    // Criar um blob com o conteúdo
    const blob = new Blob([content], { type: 'text/plain' });
    
    // Criar um link para download
    const link = document.createElement('a');
    link.href = URL.createObjectURL(blob);
    link.download = randomFileName;
    
    // Simular clique para download
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    
    console.log(`Arquivo salvo como: ${randomFileName}`);
    return randomFileName;
}

// Exemplo de uso:
// Alterar o texto de um elemento (por exemplo, um parágrafo)
const elementChanged = changeElementText('p', 'Texto alterado via script DOM!');

if (elementChanged) {
    // Salvar o novo conteúdo em um arquivo com nome aleatório
    const contentToSave = 'Este é o conteúdo salvo após a alteração do DOM: Texto alterado via script DOM!';
    const fileName = saveToFileWithRandomName(contentToSave, 'txt');
}

// Exportar funções para uso em outros contextos, se necessário
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        generateRandomFileName,
        changeElementText,
        saveToFileWithRandomName
    };
}