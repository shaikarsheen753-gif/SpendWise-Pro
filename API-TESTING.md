# API testing (Postman / Thunder Client)

`GET http://localhost:3000/api/health` is public and should return `200`.

For all other routes add header:
`Authorization: Bearer YOUR_SUPABASE_ACCESS_TOKEN`

Also add `Content-Type: application/json` for POST/PUT. Sign in through the app to obtain the access token from the Supabase session in browser storage. Keep it private.

- `GET /api/dashboard`
- `GET /api/expenses`
- `POST /api/expenses`
- `PUT /api/expenses/EXPENSE_UUID`
- `DELETE /api/expenses/EXPENSE_UUID`
- `GET /api/profile`
- `PUT /api/profile`

POST example:
```json
{"title":"Coffee with friends","amount":240,"category":"Food","expense_date":"2026-12-04","payment_method":"UPI","notes":"Weekend catch-up"}
```
PUT profile example:
```json
{"full_name":"Demo User"}
```
Test invalid input (expect 400), missing token (401), and unknown API path (404). Use two test accounts to confirm RLS keeps each user's expenses private.
