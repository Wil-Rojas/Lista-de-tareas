import 'package:flutter/material.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestor de Tareas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const TodoListScreen(),
    );
  }
}

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  final List<String> _tareas = [];
  final _formKey = GlobalKey<FormState>();
  final _tareaController = TextEditingController();

  @override
  void dispose() {
    _tareaController.dispose();
    super.dispose();
  }

  void _agregarTarea() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _tareas.add(_tareaController.text.trim());
      });
      _tareaController.clear();
    }
  }

  void _eliminarTarea(int index) {
    setState(() {
      _tareas.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tareas'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // ==============================================
            // FORMULARIO CON VALIDACIONES PERSONALIZADAS
            // ==============================================
            Form(
              key: _formKey,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _tareaController,
                      maxLength: 50,
                      decoration: InputDecoration(
                        hintText: 'Ingresa una tarea...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        counterText: '${_tareaController.text.length}/50',
                        prefixIcon: const Icon(Icons.task),
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        // ==========================================
                        // VALIDACIÓN 1: Campo vacío
                        // ==========================================
                        if (value == null || value.isEmpty) {
                          return '❌ La tarea no puede estar vacía';
                        }
                        
                        // ==========================================
                        // VALIDACIÓN 2: Solo espacios
                        // ==========================================
                        if (value.trim().isEmpty) {
                          return '❌ No puede ser solo espacios';
                        }
                        
                        // ==========================================
                        // VALIDACIÓN 3: NO ACEPTAR 2 ESPACIOS SEGUIDOS
                        // ==========================================
                        if (value.contains('  ')) {
                          return '❌ No se permiten dos espacios seguidos';
                        }
                        
                        // ==========================================
                        // VALIDACIÓN 4: Longitud mínima
                        // ==========================================
                        if (value.trim().length < 3) {
                          return '❌ Mínimo 3 caracteres';
                        }
                        
                        // ==========================================
                        // VALIDACIÓN 5: Primera letra mayúscula
                        // ==========================================
                        String trimmedValue = value.trim();
                        String primeraLetra = trimmedValue[0];
                        if (primeraLetra != primeraLetra.toUpperCase()) {
                          return '❌ La primera letra debe ser mayúscula';
                        }
                        
                        // ==========================================
                        // VALIDACIÓN 6: NO TODO MAYÚSCULAS
                        // ==========================================
                        if (trimmedValue == trimmedValue.toUpperCase()) {
                          return '❌ No puede estar todo en mayúsculas';
                        }
                        
                        // ==========================================
                        // VALIDACIÓN 7: Espacios al inicio/final
                        // ==========================================
                        if (value.startsWith(' ') || value.endsWith(' ')) {
                          return '❌ No debe tener espacios al inicio o final';
                        }
                        
                        // ==========================================
                        // VALIDACIÓN 8: Tarea duplicada
                        // ==========================================
                        if (_tareas.any((tarea) => 
                            tarea.toLowerCase() == value.toLowerCase())) {
                          return '❌ Esta tarea ya existe';
                        }
                        
                        return null; // ¡Todo perfecto!
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: _agregarTarea,
                      icon: const Icon(Icons.add),
                      label: const Text('Agregar'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Theme.of(context).colorScheme.onPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 40, thickness: 2),
            
            // ==============================================
            // LISTA DE TAREAS
            // ==============================================
            Expanded(
              child: _tareas.isEmpty
                  ? const Center(
                      child: Text(
                        'No hay tareas. ¡Añade la primera!',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _tareas.length,
                      itemBuilder: (context, index) {
                        return Card(
                          elevation: 2,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Theme.of(context)
                                  .colorScheme
                                  .secondaryContainer,
                              child: Text('${index + 1}'),
                            ),
                            title: Text(
                              _tareas[index],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                              onPressed: () => _eliminarTarea(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}