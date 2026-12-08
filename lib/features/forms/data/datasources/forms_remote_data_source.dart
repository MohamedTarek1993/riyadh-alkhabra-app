import 'package:dio/dio.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/wordpress_api.dart';
import '../../../../core/network/wordpress_exception.dart';
import '../../../../core/utils/saudi_contact.dart';
import '../../domain/entities/form_options.dart';

class FormsRemoteDataSource {
  FormsRemoteDataSource(this._api);

  final WordpressApi _api;

  Future<FormOptions> fetchOptions({required String lang}) async {
    final Map<String, dynamic> json = await _api.getMap(
      ApiEndpoints.appForms,
      query: {'lang': lang},
    );
    return FormOptions.fromJson(json);
  }

  Future<int> submit({
    required String formType,
    required Map<String, String> fields,
    required String lang,
  }) async {
    final Map<String, String> prepared = _preparedFields(fields);
    try {
      return await _submitPlugin(
        formType: formType,
        fields: prepared,
        lang: lang,
      );
    } on WordpressException catch (error) {
      if (error.statusCode != 404) {
        rethrow;
      }
      await _submitElementor(formType: formType, fields: prepared);
      return 0;
    }
  }

  Map<String, String> _preparedFields(Map<String, String> fields) {
    return {
      for (final MapEntry<String, String> field in fields.entries)
        field.key: switch (field.key) {
          'phone' => normalizeSaudiMobile(field.value) ?? field.value.trim(),
          'national_id' => normalizeNationalId(field.value),
          _ => field.value.trim(),
        },
    };
  }

  Future<int> _submitPlugin({
    required String formType,
    required Map<String, String> fields,
    required String lang,
  }) async {
    final Map<String, dynamic> json = await _api.postMap(
      ApiEndpoints.appSubmissions,
      data: {
        'form_type': formType,
        'lang': lang,
        'fields': fields,
        'website': '',
      },
    );
    final Object? id = json['id'];
    if (id is int) {
      return id;
    }
    if (id is num) {
      return id.toInt();
    }
    return 0;
  }

  Future<void> _submitElementor({
    required String formType,
    required Map<String, String> fields,
  }) async {
    final _ElementorForm? target = _elementorForm(formType, fields);
    if (target == null) {
      throw const WordpressException(message: 'تعذر إرسال النموذج');
    }

    final Map<String, dynamic> body = {
      'action': 'elementor_pro_forms_send_form',
      'post_id': target.postId,
      'form_id': target.formId,
      'referer_title': target.refererTitle,
      'queried_id': target.postId,
      'referrer': target.referrer,
      for (final MapEntry<String, String> field in target.fields.entries)
        'form_fields[${field.key}]': field.value,
    };

    final Map<String, dynamic> json = await _api.postForm(
      ApiEndpoints.adminAjaxUrl,
      FormData.fromMap(body),
    );
    if (json['success'] == true) {
      return;
    }

    throw WordpressException(message: _elementorError(json));
  }

  String _elementorError(Map<String, dynamic> json) {
    final Object? data = json['data'];
    if (data is Map) {
      final Object? errors = data['errors'];
      if (errors is Map) {
        final List<String> messages = errors.values
            .whereType<String>()
            .map((message) => message.trim())
            .where((message) => message.isNotEmpty)
            .toList();
        if (messages.isNotEmpty) {
          return messages.join('\n');
        }
      }
      if (data['message'] is String && (data['message'] as String).isNotEmpty) {
        return data['message'] as String;
      }
    }
    return 'تعذر إرسال النموذج';
  }

  String _membershipNotes(String nationalId, String notes) {
    final String idLine = nationalId.isEmpty ? '' : 'رقم الهوية: $nationalId';
    if (idLine.isEmpty) {
      return notes;
    }
    if (notes.isEmpty) {
      return idLine;
    }
    return '$idLine\n$notes';
  }

  _ElementorForm? _elementorForm(String formType, Map<String, String> fields) {
    String value(String key) => fields[key]?.trim() ?? '';

    return switch (formType) {
      'contact' => _ElementorForm(
        postId: '29',
        formId: '8c08457',
        refererTitle: 'تواصل معنا',
        referrer: ApiEndpoints.contactPageUrl,
        fields: {
          'fullName': value('full_name'),
          'email': value('email'),
          'whatsappNumber': value('phone'),
          'messageType': value('subject'),
          'message': value('message'),
        },
      ),
      'membership' => _ElementorForm(
        postId: '59',
        formId: '5e38954',
        refererTitle: 'العضويات',
        referrer: ApiEndpoints.membershipsArchiveUrl,
        fields: {
          'fullName': value('full_name'),
          // Both tel inputs are validated as a 05 mobile, including رقم الهوية.
          'whatsappNumber': value('phone'),
          'email': value('email'),
          'field_b6b5024': value('phone'),
          'messageType': value('membership_type'),
          'field_619d492': value('birth_date'),
          'message': _membershipNotes(value('national_id'), value('notes')),
        },
      ),
      'newsletter' => _ElementorForm(
        postId: '61',
        formId: '6fe13cf',
        refererTitle: 'الفعاليات',
        referrer: ApiEndpoints.eventsArchiveUrl,
        fields: {'email': value('email')},
      ),
      'survey' => _ElementorForm(
        postId: '1774',
        formId: 'b1a7bb0',
        refererTitle: 'الاستطلاعات',
        referrer: ApiEndpoints.surveysPageUrl,
        fields: {
          if (value('name').isNotEmpty) 'fullName': value('name'),
          'email': value('email'),
          'whatsappNumber': value('satisfaction'),
          'messageType': value('favorite'),
          'message': value('improvement'),
        },
      ),
      'job' => _ElementorForm(
        postId: '975',
        formId: '4fbe430',
        refererTitle: 'التوظيف',
        referrer: ApiEndpoints.careersPageUrl,
        fields: {
          'fullName': value('full_name'),
          'email': value('email'),
          'whatsappNumber': value('phone'),
          'messageType': value('job_title'),
          'field_9c40803': value('experience'),
          'message': value('about'),
        },
      ),
      _ => null,
    };
  }
}

class _ElementorForm {
  const _ElementorForm({
    required this.postId,
    required this.formId,
    required this.refererTitle,
    required this.referrer,
    required this.fields,
  });

  final String postId;
  final String formId;
  final String refererTitle;
  final String referrer;
  final Map<String, String> fields;
}
