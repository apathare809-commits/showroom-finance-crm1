# पुढील सेटअप — Showroom Finance CRM

प्रोजेक्टमध्ये Supabase Auth, Postgres schema आणि Row Level Security policies तयार आहेत.
लाइव्ह क्लाउड सुरू करण्यासाठी तुमच्या Supabase प्रोजेक्टची माहिती आवश्यक आहे.

## मला द्यायची माहिती
1. Supabase Project URL — `https://....supabase.co`
2. Supabase publishable/anon key — `eyJ...`

**कधीही `service_role` / secret key पाठवू नका.** ती ब्राउझर अॅपमध्ये वापरायची नसते.

## Supabase मध्ये करायचे एकदाच काम
- Supabase Dashboard → SQL Editor → `supabase/schema.sql` मधील संपूर्ण SQL Run करा.
- Authentication → Providers मध्ये Email सुरू ठेवा.
- Authentication → URL Configuration मध्ये तुमच्या नंतरच्या hosting URL ला redirect URL म्हणून जोडा.

मिळालेल्या Project URL आणि publishable/anon key वापरून `.env` तयार करता येईल.
त्यानंतर hosting provider वर deploy करून production URL तपासता येईल.

## महत्त्वाची मर्यादा
सध्याचे RLS नियम प्रत्येक login account ला त्याचे स्वतःचे records दाखवतात.
एकाच showroom मधील अनेक executives ना समान leads पाहायचे असल्यास स्वतंत्र showroom/team membership आणि policies जोडणे आवश्यक आहे.
