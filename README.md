# Definición de Variables en Ansible y Guardado en Archivo con Nombre Aleatorio

Este proyecto demuestra cómo definir variables en un playbook de Ansible y guardarlas en un archivo con un nombre generado aleatoriamente.

## Contenido del Proyecto

1. `ansible_save_vars.yml` - Playbook básico que define variables y las guarda en un archivo con nombre aleatorio
2. `vars_file.yml` - Archivo que contiene variables definidas externamente
3. `complete_ansible_playbook.yml` - Playbook más completo que usa variables de un archivo externo
4. Este archivo README.md

## Cómo Funciona

### Variables en Playbooks

Las variables en Ansible se pueden definir de varias maneras:

1. **Dentro del playbook** usando el bloque `vars:`
2. **En archivos externos** usando `vars_files:`
3. **Durante la ejecución** con `set_fact:` o `vars:`

### Generación de Nombres Aleatorios

Para generar un nombre aleatorio para el archivo, usamos expresiones como:
```yaml
random_filename: "/tmp/ansible_vars_{{ 10000 | random }}_{{ ansible_date_time.iso8601_micro | replace(':', '') | replace('-', '') | replace('.', '') }}.txt"
```

Esto combina:
- Un número aleatorio generado con `10000 | random`
- La marca de tiempo en formato ISO8601 microsegundos
- Reemplazo de caracteres especiales para asegurar un nombre de archivo válido

### Guardado de Variables en Archivo

Usamos el módulo `copy` con el parámetro `content` para guardar las variables en un archivo:

```yaml
- name: Save variables to file with random name
  copy:
    content: |
      Variable 1: {{ my_variable1 }}
      Variable 2: {{ my_variable2 }}
      Variable 3: {{ my_variable3 | to_nice_yaml }}
    dest: "{{ random_filename }}"
```

## Ejecución

Para ejecutar los playbooks:

```bash
# Ejecutar el playbook básico
ansible-playbook ansible_save_vars.yml

# Ejecutar el playbook completo
ansible-playbook complete_ansible_playbook.yml
```

## Consideraciones Importantes

1. **Variables Reservadas**: Evita usar nombres de variables que sean reservadas por Ansible, como `environment`, ya que pueden causar conflictos.

2. **gather_facts**: Para acceder a variables como `ansible_date_time`, asegúrate de tener `gather_facts: yes` en tu playbook.

3. **Seguridad**: Ten en cuenta que guardar variables en archivos puede presentar riesgos de seguridad si contienen información sensible.

## Uso Práctico

Este patrón es útil para:
- Almacenar información dinámica durante la ejecución de playbooks
- Compartir datos entre diferentes plays o hosts
- Registrar valores calculados durante la ejecución
- Crear archivos de configuración personalizados