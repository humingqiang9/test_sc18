<template>
  <div>
    <h2>Lista Original:</h2>
    <ul>
      <li v-for="item in items" :key="item.id">{{ item.name }} - {{ item.category }}</li>
    </ul>
    
    <h2>Filtrar por Categoria:</h2>
    <input v-model="filterCategory" placeholder="Digite a categoria" />
    
    <h2>Lista Filtrada:</h2>
    <ul>
      <li v-for="item in filteredItems" :key="item.id">{{ item.name }} - {{ item.category }}</li>
    </ul>
  </div>
</template>

<script>
export default {
  name: 'FilteredList',
  data() {
    return {
      filterCategory: '',
      items: [
        { id: 1, name: 'Maçã', category: 'fruta' },
        { id: 2, name: 'Carro', category: 'veículo' },
        { id: 3, name: 'Banana', category: 'fruta' },
        { id: 4, name: 'Bicicleta', category: 'veículo' },
        { id: 5, name: 'Laranja', category: 'fruta' },
        { id: 6, name: 'Cadeira', category: 'móvel' },
        { id: 7, name: 'Moto', category: 'veículo' }
      ]
    }
  },
  computed: {
    filteredItems() {
      // Computed property que filtra a lista com base na categoria
      if (!this.filterCategory) {
        return this.items;
      }
      return this.items.filter(item => 
        item.category.toLowerCase().includes(this.filterCategory.toLowerCase())
      );
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}
h2 {
  color: #333;
}
ul {
  list-style-type: none;
  padding: 0;
}
li {
  padding: 5px 0;
  border-bottom: 1px solid #eee;
}
input {
  padding: 8px;
  margin-bottom: 15px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>