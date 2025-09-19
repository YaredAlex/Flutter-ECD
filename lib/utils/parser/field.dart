import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class Field {
  final String fieldtype;
  final String fieldname;
  final String label;
  final bool readOnly;
  final bool reqd;
  final String? placeholder;
  final List<String>? optionsData;

  final List<String>? options;
  bool showDivider = true;

  Field({
    required this.fieldtype,
    required this.fieldname,
    required this.label,
    this.readOnly = false,
    this.reqd = false,
    this.showDivider = true,
    this.placeholder,
    this.options,
    this.optionsData,
  });
  Map<String, dynamic> toJson() {
    int readOnly = this.readOnly ? 1 : 0;
    int reqd = this.reqd ? 1 : 0;
    String options = this.options?.join("\n") ?? "";
    return {
      'fieldtype': fieldtype,
      'fieldname': fieldname,
      'label': label,
      'readOnly': readOnly,
      'reqd': reqd,
      'showDivider': showDivider,
      'placeholder': placeholder,
      'options': options,
      'optionsData': optionsData,
    };
  }

  factory Field.fromJson(Map<String, dynamic> json) {
    int readOnly = json['readOnly'] ?? 0;
    int reqd = json['reqd'] ?? 0;
    String label = json['label'] ?? "";
    List<String>? optionsData;
    if (json['optionsData'] != null) {
      optionsData = (json['optionsData'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList();
    }
    return Field(
      fieldtype: json['fieldtype'],
      fieldname: json['fieldname'],
      label: label,
      readOnly: readOnly == 1 ? true : false,
      reqd: reqd == 1 ? true : false,
      showDivider: json['showDivider'] ?? true,
      placeholder: json['placeholder'] ?? label,
      options: json['options'] != null ? json['options'].split("\n") : [""],
      optionsData: optionsData,
    );
  }
}

/// Builder signature: create a widget for a field and bind it to `value.value`.
typedef FieldWidgetBuilder = Widget Function(
  BuildContext context,
  Field field,
  Rxn<dynamic> value,
);

/// Public map: Frappe fieldtype -> Flutter widget builder
final Map<String, FieldWidgetBuilder> fieldtypeWidgetMap = {
  'Section Break': _buildSectionBreak,
  'Data': _buildTextField,
  'Text': _buildLongTextField,
  'Small Text': _buildTextField,
  'Long Text': _buildLongTextField,
  'Code': _buildCodeField,
  'Int': _buildIntField,
  'Float': _buildFloatField,
  'Currency': _buildCurrencyField,
  'Percent': _buildPercentField,
  'Check': _buildCheckbox,
  'Select': _buildSelectField,
  'MultiSelect': _buildMultiSelectChips,
  'Link': _buildLinkField, // replace with your autocomplete/search
  'Dynamic Link':
      _buildLinkField, // same as Link but your side should resolve doctype
  'Date': _buildDateField,
  'Datetime': _buildDateTimeField,
  'Time': _buildTimeField,
  'Read Only': _buildReadOnlyField,
  'Attach': _buildAttachField, // stub – wire to picker/uploader
  'Attach Image':
      _buildAttachImageField, // stub – wire to image picker/uploader
  'Image': _buildAttachImageField,
  'Color': _buildColorField, // simple hex input for now
  'Rating': _buildRatingField, // 1–5 stars
  'Phone': _buildPhoneField,
  'Email': _buildEmailField,
  'URL': _buildUrlField,
  'Barcode': _buildTextField, // or a scanner button
  'Signature': _buildSignatureStub, // stub – integrate a signature pad
  'HTML': _buildHtmlViewerStub, // read-only viewer (or rich editor lib)
  'Button': _buildButtonField, // action button
  'Table': _buildTableStub, // stub – embed your table UI
  'Table MultiSelect': _buildTableStub, // stub
};

/// ---------- Builders (simple, extend as needed) ----------

Widget _labelWrap(Field field, Widget child) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (field.label.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: field.label,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  if (field.reqd)
                    const TextSpan(
                      text: ' *',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ),
          ),
        child,
      ],
    );

InputDecoration _dec(Field field) => InputDecoration(
      hintText: field.placeholder ?? field.label,
      isDense: true,
      border: const OutlineInputBorder(),
      fillColor: Colors.white,
      filled: true,
      // You can style errors globally via Theme
    );

Widget _buildSectionBreak(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (f.showDivider) const Divider(),
        const SizedBox(
          height: 8,
        ),
        Text(
          "${f.label}",
          style: Theme.of(ctx).textTheme.titleLarge,
        ),
      ],
    ),
  );
}

Widget _buildTextField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    TextFormField(
      enabled: !f.readOnly,
      initialValue: (v.value ?? '').toString(),
      decoration: _dec(f),
      onChanged: (s) => v.value = s,
      validator:
          f.reqd ? (s) => (s == null || s.isEmpty) ? 'Required' : null : null,
    ),
  );
}

Widget _buildLongTextField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    TextFormField(
      enabled: !f.readOnly,
      initialValue: (v.value ?? '').toString(),
      maxLines: 5,
      minLines: 3,
      decoration: _dec(f),
      onChanged: (s) => v.value = s,
      validator:
          f.reqd ? (s) => (s == null || s.isEmpty) ? 'Required' : null : null,
    ),
  );
}

Widget _buildCodeField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    TextFormField(
      enabled: !f.readOnly,
      initialValue: (v.value ?? '').toString(),
      maxLines: 8,
      decoration: _dec(f),
      onChanged: (s) => v.value = s,
    ),
  );
}

Widget _buildIntField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    TextFormField(
      enabled: !f.readOnly,
      initialValue: (v.value ?? '').toString(),
      decoration: _dec(f),
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: (s) => v.value = int.tryParse(s),
      validator:
          f.reqd ? (s) => (s == null || s.isEmpty) ? 'Required' : null : null,
    ),
  );
}

Widget _buildFloatField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    TextFormField(
      enabled: !f.readOnly,
      initialValue: (v.value ?? '').toString(),
      decoration: _dec(f),
      keyboardType:
          const TextInputType.numberWithOptions(decimal: true, signed: false),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
      onChanged: (s) => v.value = double.tryParse(s),
      validator:
          f.reqd ? (s) => (s == null || s.isEmpty) ? 'Required' : null : null,
    ),
  );
}

Widget _buildCurrencyField(BuildContext c, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    TextFormField(
      enabled: !f.readOnly,
      initialValue: (v.value ?? '').toString(),
      decoration: _dec(f)
          .copyWith(prefixText: '\u{20B1} ' /* change to your currency */),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
      onChanged: (s) => v.value = double.tryParse(s),
    ),
  );
}

Widget _buildPercentField(BuildContext c, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    TextFormField(
      enabled: !f.readOnly,
      initialValue: (v.value ?? '').toString(),
      decoration: _dec(f).copyWith(suffixText: '%'),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
      onChanged: (s) => v.value = double.tryParse(s),
    ),
  );
}

Widget _buildCheckbox(BuildContext ctx, Field f, Rxn<dynamic> v) {
  v.value ??= false;
  return CheckboxListTile(
    title: Text(f.label),
    value: (v.value ?? false) == true,
    onChanged: f.readOnly ? null : (val) => v.value = val ?? false,
    controlAffinity: ListTileControlAffinity.leading,
  );
}

Widget _buildSelectField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  final opts =
      (f.options ?? const []).where((o) => o.trim().isNotEmpty).toList();
  return _labelWrap(
    f,
    DropdownButtonFormField2<String>(
      value: (v.value is String && opts.contains(v.value))
          ? v.value as String
          : null,
      isExpanded: true,
      items:
          opts.map((o) => DropdownMenuItem(value: o, child: Text(o))).toList(),
      onChanged: f.readOnly ? null : (val) => v.value = val,
      decoration: _dec(f),
      validator:
          f.reqd ? (s) => (s == null || s.isEmpty) ? 'Required' : null : null,
    ),
  );
}

Widget _buildMultiSelectChips(BuildContext ctx, Field f, Rxn<dynamic> v) {
  final opts =
      (f.options ?? const []).where((o) => o.trim().isNotEmpty).toList();
  v.value ??= <String>[];
  final List<String> selected = List<String>.from(v.value as List);
  return _labelWrap(
    f,
    Wrap(
      spacing: 8,
      runSpacing: -6,
      children: [
        for (final o in opts)
          FilterChip(
            label: Text(o),
            selected: selected.contains(o),
            onSelected: f.readOnly
                ? null
                : (sel) {
                    if (sel) {
                      selected.add(o);
                    } else {
                      selected.remove(o);
                    }
                    v.value = List<String>.from(selected);
                  },
          ),
      ],
    ),
  );
}

Widget _buildDateField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  DateTime? current = _parseDate(v.value);
  final controller =
      TextEditingController(text: current == null ? '' : _fmtDate(current));
  return _labelWrap(
    f,
    TextFormField(
      controller: controller,
      readOnly: true,
      decoration:
          _dec(f).copyWith(suffixIcon: const Icon(Icons.calendar_today)),
      validator:
          f.reqd ? (s) => (s == null || s.isEmpty) ? 'Required' : null : null,
      onTap: f.readOnly
          ? null
          : () async {
              final picked = await showDatePicker(
                context: ctx,
                firstDate: DateTime(1900),
                lastDate: DateTime(2100),
                initialDate: current ?? DateTime.now(),
              );
              if (picked != null) {
                v.value = picked.toIso8601String();
                controller.text = _fmtDate(picked);
              }
            },
    ),
  );
}

Widget _buildTimeField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  TimeOfDay? current = _parseTime(v.value);
  final controller =
      TextEditingController(text: current == null ? '' : current.format(ctx));
  return _labelWrap(
    f,
    TextFormField(
      controller: controller,
      readOnly: true,
      decoration: _dec(f).copyWith(suffixIcon: const Icon(Icons.schedule)),
      validator:
          f.reqd ? (s) => (s == null || s.isEmpty) ? 'Required' : null : null,
      onTap: f.readOnly
          ? null
          : () async {
              final picked = await showTimePicker(
                  context: ctx, initialTime: current ?? TimeOfDay.now());
              if (picked != null) {
                v.value =
                    '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
                controller.text = picked.format(ctx);
              }
            },
    ),
  );
}

Widget _buildDateTimeField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  // Simple: pick date then time
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _buildDateField(ctx, f, v),
      const SizedBox(height: 8),
      _buildTimeField(ctx, f, v),
    ],
  );
}

Widget _buildReadOnlyField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    TextFormField(
      enabled: false,
      initialValue: (v.value ?? '').toString(),
      decoration: _dec(f),
    ),
  );
}

Widget _buildLinkField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  // Basic text; replace with Autocomplete/search against your backend
  final opts =
      (f.optionsData ?? const []).where((o) => o.trim().isNotEmpty).toList();
  return _labelWrap(
    f,
    DropdownButtonFormField2<String>(
      value: (v.value is String && opts.contains(v.value))
          ? v.value as String
          : null,
      isExpanded: true,
      items:
          opts.map((o) => DropdownMenuItem(value: o, child: Text(o))).toList(),
      onChanged: f.readOnly ? null : (val) => v.value = val,
      decoration: _dec(f),
      validator:
          f.reqd ? (s) => (s == null || s.isEmpty) ? 'Required' : null : null,
    ),
    // TextFormField(
    //   enabled: !f.readOnly,
    //   initialValue: (v.value ?? '').toString(),
    //   decoration: _dec(f).copyWith(suffixIcon: const Icon(Icons.search)),
    //   onChanged: (s) => v.value = s,
    //   validator:
    //       f.reqd ? (s) => (s == null || s.isEmpty) ? 'Required' : null : null,
    // ),
  );
}

Widget _buildAttachField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    Row(
      children: [
        Expanded(
          child: Text(
            (v.value == null || (v.value as String).isEmpty)
                ? 'No file selected'
                : v.value as String,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton.icon(
          onPressed: f.readOnly
              ? null
              : () async {
                  // TODO: integrate file picker & upload; set v.value to file URL/path
                  ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(
                      content: Text('Attach: integrate file picker')));
                },
          icon: const Icon(Icons.attach_file),
          label: const Text('Upload'),
        ),
      ],
    ),
  );
}

Widget _buildAttachImageField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  final hasImg = v.value is String && (v.value as String).isNotEmpty;
  return _labelWrap(
    f,
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(ctx).dividerColor),
              borderRadius: BorderRadius.circular(8),
            ),
            child: hasImg
                ? Image.network(v.value as String,
                    fit: BoxFit.cover) // or Image.file
                : const Center(child: Text('No image')),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            ElevatedButton.icon(
              onPressed: f.readOnly
                  ? null
                  : () {
                      ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(
                          content: Text('Attach Image: integrate picker')));
                    },
              icon: const Icon(Icons.image),
              label: const Text('Pick Image'),
            ),
            const SizedBox(width: 8),
            if (hasImg)
              TextButton.icon(
                onPressed: f.readOnly ? null : () => v.value = '',
                icon: const Icon(Icons.delete),
                label: const Text('Remove'),
              ),
          ],
        ),
      ],
    ),
  );
}

Widget _buildColorField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  final controller =
      TextEditingController(text: (v.value ?? '#FFFFFF').toString());
  return _labelWrap(
    f,
    TextFormField(
      controller: controller,
      enabled: !f.readOnly,
      decoration: _dec(f).copyWith(prefixText: '#'),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9a-fA-F#]'))
      ],
      onChanged: (s) => v.value = s,
    ),
  );
}

Widget _buildRatingField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  v.value ??= 0;
  int rating = (v.value as num).toInt().clamp(0, 5);
  return _labelWrap(
    f,
    Wrap(
      spacing: 4,
      children: List.generate(5, (i) {
        final filled = i < rating;
        return IconButton(
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          icon: Icon(filled ? Icons.star : Icons.star_border),
          onPressed: f.readOnly
              ? null
              : () {
                  v.value = i + 1;
                },
        );
      }),
    ),
  );
}

Widget _buildPhoneField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    TextFormField(
      enabled: !f.readOnly,
      initialValue: (v.value ?? '').toString(),
      decoration: _dec(f),
      keyboardType: TextInputType.phone,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9+\-() ]'))
      ],
      onChanged: (s) => v.value = s,
    ),
  );
}

Widget _buildEmailField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    TextFormField(
      enabled: !f.readOnly,
      initialValue: (v.value ?? '').toString(),
      decoration: _dec(f),
      keyboardType: TextInputType.emailAddress,
      onChanged: (s) => v.value = s,
      validator: (s) {
        if (f.reqd && (s == null || s.isEmpty)) return 'Required';
        if (s != null &&
            s.isNotEmpty &&
            !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(s)) return 'Invalid email';
        return null;
      },
    ),
  );
}

Widget _buildUrlField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    TextFormField(
      enabled: !f.readOnly,
      initialValue: (v.value ?? '').toString(),
      decoration: _dec(f),
      keyboardType: TextInputType.url,
      onChanged: (s) => v.value = s,
    ),
  );
}

Widget _buildButtonField(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return Align(
    alignment: Alignment.centerLeft,
    child: ElevatedButton(
      onPressed: () {
        // Emit an action; you can use callbacks or a controller.
        ScaffoldMessenger.of(ctx)
            .showSnackBar(SnackBar(content: Text('Pressed ${f.label}')));
      },
      child: Text(f.label.isEmpty ? 'Action' : f.label),
    ),
  );
}

Widget _buildSignatureStub(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    Container(
      height: 160,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(ctx).dividerColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text('Signature pad: integrate signature widget'),
    ),
  );
}

Widget _buildHtmlViewerStub(BuildContext ctx, Field f, Rxn<dynamic> v) {
  return _labelWrap(
    f,
    Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(ctx).dividerColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text((v.value ?? '').toString().isEmpty
          ? 'HTML content'
          : v.value.toString()),
    ),
  );
}

Widget _buildTableStub(BuildContext ctx, Field f, Rxn<dynamic> v) {
  // v.value could be List<Map<String, dynamic>>
  return _labelWrap(
    f,
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 160,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(ctx).dividerColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text('Table: integrate rows editor'),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: f.readOnly ? null : () {},
          icon: const Icon(Icons.add),
          label: const Text('Add Row'),
        ),
      ],
    ),
  );
}

/// ---------- Helpers ----------

DateTime? _parseDate(dynamic v) {
  if (v is DateTime) return v;
  if (v is String && v.isNotEmpty) {
    try {
      return DateTime.parse(v);
    } catch (_) {}
  }
  return null;
}

String _fmtDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

TimeOfDay? _parseTime(dynamic v) {
  if (v is TimeOfDay) return v;
  if (v is String && RegExp(r'^\d{2}:\d{2}').hasMatch(v)) {
    final parts = v.split(':');
    final h = int.tryParse(parts[0]) ?? 0;
    final m = int.tryParse(parts[1]) ?? 0;
    return TimeOfDay(hour: h, minute: m);
  }
  return null;
}
