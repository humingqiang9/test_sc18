const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是一个数组');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number') {
            throw new Error('数组中的所有元素必须是数字');
        }
        return num % 2 === 0;
    });
}

/**
 * 生成随机文件名
 * @param {string} extension - 文件扩展名，默认为 '.txt'
 * @returns {string} - 随机文件名
 */
function generateRandomFileName(extension = '.txt') {
    const timestamp = Date.now();
    const randomNum = Math.floor(Math.random() * 1000000);
    return `output_${timestamp}_${randomNum}${extension}`;
}

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} directory - 保存文件的目录，默认为当前目录
 * @returns {string} - 保存的文件路径
 */
function filterEvenNumbersAndSave(arr, directory = './') {
    try {
        // 过滤偶数
        const evenNumbers = filterEvenNumbers(arr);
        
        // 生成随机文件名
        const fileName = generateRandomFileName('.json');
        const filePath = path.join(directory, fileName);
        
        // 将偶数数组转换为JSON字符串
        const dataToSave = JSON.stringify(evenNumbers, null, 2);
        
        // 写入文件
        fs.writeFileSync(filePath, dataToSave, 'utf8');
        
        console.log(`偶数已过滤并保存到文件: ${filePath}`);
        console.log(`过滤出的偶数: [${evenNumbers.join(', ')}]`);
        
        return filePath;
    } catch (error) {
        console.error('保存文件时发生错误:', error.message);
        throw error;
    }
}

// 示例用法
if (require.main === module) {
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
    console.log('原始数组:', testArray);
    
    const result = filterEvenNumbersAndSave(testArray, '/workspace');
    
    console.log('文件已创建:', result);
}

// 导出函数以供其他模块使用
module.exports = {
    filterEvenNumbers,
    filterEvenNumbersAndSave,
    generateRandomFileName
};