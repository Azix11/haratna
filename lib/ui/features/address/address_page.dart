import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/demo/service_areas.dart';
import '../../../data/repositories/session_repository.dart';
import '../../../domain/models/delivery_address.dart';
import '../../../l10n/l10n.dart';
import '../../core/widgets/form_layout.dart';
import '../../core/widgets/shop_page.dart';

/// تُستخدم مرتين: إضافة العنوان أول مرة، وتعديله من "حسابي".
class AddressPage extends StatefulWidget {
  const AddressPage({super.key, this.onBack, this.onSaved});

  final VoidCallback? onBack;
  final VoidCallback? onSaved;

  @override
  State<AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends State<AddressPage> {
  final _form = GlobalKey<FormState>();
  late final _saved = context.read<SessionRepository>().address;
  late final _street = TextEditingController(text: _saved?.street);
  late final _details = TextEditingController(text: _saved?.details);
  late String? _cityId = findCity(_saved?.cityId)?.id;
  late String? _districtId = findDistrict(
    findCity(_cityId),
    _saved?.districtId,
  )?.id;

  @override
  void dispose() {
    _street.dispose();
    _details.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    await context.read<SessionRepository>().saveAddress(
      DeliveryAddress(
        cityId: _cityId!,
        districtId: _districtId!,
        street: _street.text.trim(),
        details: _details.text.trim(),
      ),
    );
    if (mounted) widget.onSaved?.call();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final districts = findCity(_cityId)?.districts ?? const [];

    return ShopPage(
      title: l10n.addressTitle,
      onBack: widget.onBack,
      child: Form(
        key: _form,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: FormLayout(
          heading: l10n.addressHeading,
          body: Text(l10n.addressBody, style: text.bodyLarge),
          fields: [
            DropdownButtonFormField<String>(
              key: const Key('address_city'),
              initialValue: _cityId,
              isExpanded: true,
              style: text.bodyLarge,
              decoration: InputDecoration(labelText: l10n.cityLabel),
              items: [
                for (final city in serviceAreas)
                  DropdownMenuItem(
                    value: city.id,
                    child: Text(city.name.of(l10n.localeName)),
                  ),
              ],
              onChanged: (id) => setState(() {
                if (id != _cityId) _districtId = null;
                _cityId = id;
              }),
              validator: (id) => id == null ? l10n.cityError : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              // مفتاح مرتبط بالمدينة حتى يتصفّر الحي عند تغييرها.
              key: Key('address_district_$_cityId'),
              initialValue: _districtId,
              isExpanded: true,
              style: text.bodyLarge,
              decoration: InputDecoration(labelText: l10n.districtLabel),
              items: [
                for (final district in districts)
                  DropdownMenuItem(
                    value: district.id,
                    child: Text(district.name.of(l10n.localeName)),
                  ),
              ],
              onChanged: _cityId == null
                  ? null
                  : (id) => setState(() => _districtId = id),
              validator: (id) => id == null ? l10n.districtError : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('address_street'),
              controller: _street,
              textInputAction: TextInputAction.next,
              style: text.bodyLarge,
              decoration: InputDecoration(labelText: l10n.streetLabel),
              validator: (value) => value == null || value.trim().isEmpty
                  ? l10n.streetError
                  : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('address_details'),
              controller: _details,
              maxLines: 2,
              style: text.bodyLarge,
              decoration: InputDecoration(
                labelText: l10n.detailsLabel,
                hintText: l10n.detailsHint,
              ),
            ),
          ],
          action: FilledButton(
            onPressed: _submit,
            child: Text(l10n.saveAddress),
          ),
        ),
      ),
    );
  }
}
