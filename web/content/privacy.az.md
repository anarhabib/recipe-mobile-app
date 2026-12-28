# Məxfilik siyasəti

Yenilənib: {updated}

Nush resept, qidalanma gündəliyi və alış siyahısı tətbiqidir. Bu səhifə tətbiqin və saytın hansı məlumatı saxladığını, harada saxladığını və onu necə sildiyini izah edir. Nush-da reklam və izləmə (analitika) yoxdur, məlumatını heç kimə satmırıq.

## Hesabsız istifadə

Nush hesabsız da işləyir. Onda sevimlilər, səbət, gündəlik, həftəlik plan, evdəki ərzaqlar, hədəflər və yazdığın reseptlər yalnız telefonunda qalır. Tətbiq serverimizdən resept və şəkilləri yükləyir, bunun üçün ad və ya e-poçt lazım deyil.

## Yalnız telefonunda qalanlar

- Boyun, çəkin, yaşın, cinsin və aktivliyin. Bunlar yalnız gündəlik hədəfləri hesablamaq üçündür və serverə göndərilmir.
- Həftəlik menyu üçün seçimlərin.
- Story kartı üçün çəkdiyin şəkillər, onları özün başqa tətbiqdə paylaşana qədər.
- Tətbiqin dili və xatırlatma seçimlərin.

## Hesab açanda saxlananlar

- **Giriş üçün:** e-poçt ünvanın və şifrənin şifrələnmiş izi. Google ilə girəndə Google bizə e-poçtunu, adını və profil şəklinin ünvanını verir. Onları başqa istifadəçilərə göstərmirik.
- **Profilin:** @adın, istəsən görünən adın, özün haqqında qısa mətn və profil şəklin.
- **Siyahıların:** sevimlilər, evdəki ərzaqlar, səbət, gündəlik, həftəlik plan, gündəlik hədəflər, öz yeməklərin və yazdığın reseptlər şəkilləri ilə. Bunlar telefonların arasında eyni qalsın deyə saxlanır. Reseptə qoyduğun şəkildən çəkildiyi yer və vaxt silinir.
- **Əlaqələrin:** kimi izlədiyin və kimi blokladığın.
- **Ailən:** ailə qursan və ya ailəyə qoşulsan, ailənin adı, üzvləri və dəvət kodu.
- **Şikayətlərin:** kimdən və ya nədən, hansı səbəblə şikayət etdiyin və yazdığın qeyd. Onları yalnız biz görürük.

## Başqaları nə görür

- Hesabı olan istifadəçilər səni @adın və ya görünən adınla tapa bilər. Onlar adlarını, özün haqqında mətni, profil şəklini, paylaşdığın reseptlərin, izləyicilərinin və izlədiklərinin sayını görür.
- Yazdığın resept əvvəlcə yalnız sənə görünür. "İzləyicilər" seçsən, səni izləyən hər kəs onu görür. Səni hesabı olan istənilən adam izləyə bilər. Bunu istədiyin vaxt geri götürə bilərsən.
- Bir reseptin altına "Mən də bişirdim" şəkli əlavə etsən, onu səni izləyənlər görür. Reseptin neçə adam tərəfindən bişirildiyini isə hamı görə bilər, adlar göstərilmədən.
- Gündəliyini, planını, hədəflərini, səbətini və ərzaqlarını heç kim görmür.
- Ailə üzvləri bir-birinin adını və profil şəklini, həmçinin "Ailə" seçilmiş reseptləri görür. Ailədən kənarda bunları heç kim görmür.
- Nush-u idarə edən hesabının e-poçtunu, @adını, planını və AI funksiyalarından neçə dəfə istifadə etdiyini görə bilər.
- Saytda yalnız Nush-un öz reseptləri var. İstifadəçilərin yazdığı reseptlər saytda dərc olunmur.

## Yoxlama

Resepti izləyicilərinlə paylaşanda telefonun özü şəkildə yemək olub-olmadığına baxır. Şəkil bunun üçün heç yerə göndərilmir. Android-də bu işi Google ML Kit görür və o, Google-a cihaz və işləmə sürəti haqqında texniki məlumat göndərə bilər. Paylaşılan mətnləri server qadağan olunmuş sözlərə görə yoxlayır. Üç nəfər şikayət edən resept və ya profil biz baxana qədər gizlənir.

## AI ilə işləyən funksiyalar

Boşqabın və ya soyuducunun şəklini AI ilə tanıtsan, həmin şəkil Google-un Gemini xidmətinə göndərilir. Nəticəni düzəltmək üçün yazdığın mətn də şəkillə birlikdə ora gedir. Adın, e-poçtun və yerin göndərilmir, şəkli biz saxlamırıq. Yalnız gündə neçə dəfə istifadə etdiyini sayırıq və bu sayları təxminən 30 gün saxlayırıq.

Google göndərilənləri öz xidmətlərini yaxşılaşdırmaq üçün istifadə edə bilər və onlara insan da baxa bilər. Ona görə şəkildə adam, sənəd və başqa şəxsi şey olmasın. Bu funksiyalar yalnız 18 yaşı tamam olanlar üçündür. Onlardan istifadə etməsən, Google-a heç nə getmir.

## Adsız göndərilənlər

"Rəy bildir", "Siyahıda yoxdur?" və "Bu yeməyi istəyirəm" ilə yazdıqların hesabına bağlanmır. Orada öz adını və ya əlaqəni yazma.

## Məlumat harada saxlanır

- **Supabase:** hesablar, siyahılar və şəkillər. Serverlər Almaniyada, Frankfurtdadır.
- **Cloudflare:** bu saytı göstərir. Sayt kuki işlətmir. Açıq və ya tünd rejim seçsən, seçim yalnız brauzerində saxlanır.
- **Google:** yalnız Google ilə girəndə və yuxarıdakı AI funksiyalarında.

İnternetdə hər sorğu kimi, bu xidmətlər də IP ünvanını və sorğunun vaxtını təhlükəsizlik üçün qısa müddət saxlaya bilər.

## Məlumatını silmək

Profil → Hesab → Hesabı sil. Hesabın, profilin, siyahıların, reseptlərin və şəkillərin serverdən həmişəlik silinir. Telefondakı siyahılar qalır; onları silmək üçün tətbiqi telefondan sil. Tətbiqi aça bilmirsənsə, hesabının e-poçtundan bizə yaz, biz silək.

Məlumatının surətini almaq, səhvi düzəltmək və ya sual vermək üçün də eyni ünvana yaza bilərsən.

## Uşaqlar

Nush 13 yaşından kiçik uşaqlar üçün deyil və onların məlumatını bilərəkdən toplamırıq. Uşağın hesab açdığını bilsən, bizə yaz, silək.

## Dəyişikliklər

Tətbiq yeni məlumat saxlamağa başlayanda bu səhifəni və yuxarıdakı tarixi yeniləyirik.

## Əlaqə

Nush-u müstəqil bir proqramçı hazırlayır. E-poçt: [{email}](mailto:{email})
