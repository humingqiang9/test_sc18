<template>
  <div>
    <h1>Vue Focus Input Directive Example</h1>
    <input v-focus type="text" placeholder="This input will be automatically focused" />
    <br><br>
    <input type="text" placeholder="This input will not be focused automatically" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    focus: {
      // Directive definition
      mounted(el) {
        el.focus();
      }
    }
  },
  mounted() {
    // Alternative global directive registration (if needed outside this component)
    // You can register the directive globally in main.js like:
    /*
    const app = createApp(App);
    app.directive('focus', {
      mounted(el) {
        el.focus();
      }
    });
    */
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}

input {
  padding: 10px;
  margin: 5px;
  border: 2px solid #42b983;
  border-radius: 4px;
}

input:focus {
  outline: none;
  box-shadow: 0 0 5px #42b983;
}
</style>