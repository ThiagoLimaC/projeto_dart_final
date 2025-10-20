import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/ad.dart';
import '../routes.dart';
import '../services/mock_service.dart';

class CreateAdScreen extends StatefulWidget {
  const CreateAdScreen({super.key});

  @override
  State<CreateAdScreen> createState() => _CreateAdScreenState();
}

class _CreateAdScreenState extends State<CreateAdScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _quantityController;
  late TextEditingController _photoController;
  DateTime? _expiresOn;
  String _category = 'Frutas';
  double _lat = -23.561684;
  double _lng = -46.625378;
  String _status = 'ativo';
  bool _isEditing = false;
  String? _adId;

  final List<String> _categories = const [
    'Frutas',
    'Vegetais',
    'Padaria',
    'Laticínios',
    'Outros',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _quantityController = TextEditingController();
    _photoController = TextEditingController(text: 'https://picsum.photos/400');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final ad = ModalRoute.of(context)?.settings.arguments as Ad?;
    if (ad != null && !_isEditing) {
      _isEditing = true;
      _adId = ad.id;
      _titleController.text = ad.title;
      _descriptionController.text = ad.description;
      _quantityController.text = ad.quantity;
      _photoController.text = ad.photoUrl;
      _category = ad.category;
      _expiresOn = ad.expiresOn;
      _lat = ad.lat;
      _lng = ad.lng;
      _status = ad.status;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _quantityController.dispose();
    _photoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final user = appState.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Anúncio' : 'Criar Anúncio'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: _simulatePhotoSelection,
                child: Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: NetworkImage(_photoController.text),
                      fit: BoxFit.cover,
                      onError: (_, __) {},
                    ),
                  ),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(12),
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'Adicionar/Alterar Foto (mock)',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Informe um título'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Descrição',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Informe uma descrição'
                    : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _category,
                decoration: const InputDecoration(
                  labelText: 'Categoria',
                  border: OutlineInputBorder(),
                ),
                items: _categories
                    .map((category) => DropdownMenuItem<String>(
                          value: category,
                          child: Text(category),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _category = value ?? _category),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _quantityController,
                decoration: const InputDecoration(
                  labelText: 'Quantidade',
                  hintText: 'Ex: 500g, 2 unidades',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Informe a quantidade'
                    : null,
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: _pickDate,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Data de validade',
                    border: OutlineInputBorder(),
                  ),
                  child: Text(
                    _expiresOn == null
                        ? 'Selecionar data'
                        : '${_expiresOn!.day}/${_expiresOn!.month}/${_expiresOn!.year}',
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      readOnly: true,
                      initialValue: _lat.toStringAsFixed(4),
                      decoration: const InputDecoration(
                        labelText: 'Latitude',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      readOnly: true,
                      initialValue: _lng.toStringAsFixed(4),
                      decoration: const InputDecoration(
                        labelText: 'Longitude',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _status,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'ativo', child: Text('Ativo')),
                  DropdownMenuItem(value: 'entregue', child: Text('Entregue')),
                  DropdownMenuItem(value: 'arquivado', child: Text('Arquivado')),
                ],
                onChanged: (value) => setState(() => _status = value ?? 'ativo'),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () => _saveAd(context, user.id),
                  child: Text(_isEditing ? 'Salvar alterações' : 'Publicar anúncio'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _simulatePhotoSelection() {
    setState(() {
      _photoController.text = 'https://picsum.photos/seed/${DateTime.now().millisecondsSinceEpoch}/400';
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: _expiresOn ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (selected != null) {
      setState(() => _expiresOn = selected);
    }
  }

  Future<void> _saveAd(BuildContext context, String ownerId) async {
    if (!_formKey.currentState!.validate() || _expiresOn == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha todos os campos obrigatórios.')),
      );
      return;
    }

    final ad = Ad(
      id: _adId ?? '',
      ownerId: ownerId,
      title: _titleController.text,
      description: _descriptionController.text,
      category: _category,
      expiresOn: _expiresOn!,
      quantity: _quantityController.text,
      photoUrl: _photoController.text,
      lat: _lat,
      lng: _lng,
      status: _status,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await context.read<AppState>().saveAd(ad, isEditing: _isEditing);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Anúncio publicado!')),
    );
    Navigator.popUntil(context, ModalRoute.withName(AppRoutes.home));
  }
}
