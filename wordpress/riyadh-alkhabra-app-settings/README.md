# إعدادات تطبيق نادي رياض الخبراء — WordPress Plugin

Official club: **نادي رياض الخبراء | RIYADH ALKHABRA**  
Website: https://riyadhkhabrasc.com

Adds a dashboard page to edit **static bilingual fields** (Arabic / English) for the Flutter app.

## Install

1. Zip the folder `riyadh-alkhabra-app-settings`
2. In WordPress admin: **Plugins → Add New → Upload Plugin**
3. Activate: `إعدادات تطبيق نادي رياض الخبراء | Riyadh Alkhabra App Settings`
4. If the old plugin `aljawaa-app-settings` is still listed, deactivate and delete it
5. Open menu: **نادي رياض الخبراء**

## What you can edit

- Hero title / body / badge  
- Stats labels  
- Sports section + 4 teams  
- 4 membership plans (title, price, perks)  
- Contact (address, phone, email, hours)
- Form dropdowns (subjects, memberships, jobs, experience, survey)
- Inbox email for app submissions

Submissions from the app are listed under **طلبات النماذج**.

## REST API (public)

Compatibility namespace (used by the Flutter app):

```
GET https://riyadhkhabrasc.com/wp-json/aljawaa/v1/settings?lang=ar
GET https://riyadhkhabrasc.com/wp-json/aljawaa/v1/forms?lang=ar
POST https://riyadhkhabrasc.com/wp-json/aljawaa/v1/submissions
```

Allowed `form_type` values: `contact`, `membership`, `newsletter`, `survey`, `job`.

## Notes

- Works with WPML site languages (fields are stored separately as `ar` / `en`).
- Internal option keys keep the legacy `aljawaa_*` prefix so existing settings and submissions are preserved after rename.
