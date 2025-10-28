const { expect } = require('chai');
const { add, multiply } = require('./mathUtils');

describe('Math Utility Functions', () => {
    describe('add function', () => {
        it('should add two positive numbers correctly', () => {
            const result = add(2, 3);
            expect(result).to.equal(5);
        });

        it('should add two negative numbers correctly', () => {
            const result = add(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should add a positive and negative number correctly', () => {
            const result = add(5, -3);
            expect(result).to.equal(2);
        });

        it('should handle zero correctly', () => {
            const result = add(5, 0);
            expect(result).to.equal(5);
        });
    });

    describe('multiply function', () => {
        it('should multiply two positive numbers correctly', () => {
            const result = multiply(3, 4);
            expect(result).to.equal(12);
        });

        it('should multiply two negative numbers correctly', () => {
            const result = multiply(-3, -4);
            expect(result).to.equal(12);
        });

        it('should multiply a positive and negative number correctly', () => {
            const result = multiply(5, -3);
            expect(result).to.equal(-15);
        });

        it('should handle zero correctly', () => {
            const result = multiply(5, 0);
            expect(result).to.equal(0);
        });
    });
});