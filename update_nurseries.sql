MERGE INTO NURSERIES n
USING (
    SELECT
        1 AS id,
        'خدمة لرعاية الأطفال أثناء أداء مناسك العمرة والعبادة، وتشمل أنشطة مناسبة للأطفال بحسب المعلومات المتاحة.' AS description,
        'الأولاد: من 3 إلى 6 سنوات | البنات: من 3 إلى 9 سنوات' AS age_range,
        'مجانية' AS fee,
        CAST(NULL AS VARCHAR2(1000)) AS map_url,
        'يتطلب حجزًا مسبقًا. يُرجى التأكد من توفر الخدمة وشروط الاستقبال الحالية.' AS status_note,
        CAST(NULL AS VARCHAR2(100)) AS extra_phone
    FROM DUAL

    UNION ALL SELECT
        3,
        'استضافة الأطفال بالساعة واليوم والمبيت بحسب المعلومات المتاحة.',
        'من الولادة إلى 10 سنوات بحسب المعلومات المتاحة',
        NULL,
        'https://maps.app.goo.gl/Gfct7rigyTFXB81Z8',
        'يُرجى تأكيد الخدمات والأعمار وساعات العمل والتوافر مباشرة مع المركز.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        4,
        'خدمات ضيافة ورعاية الأطفال مع الألعاب والأنشطة بحسب المعلومات المتاحة.',
        'من عمر يوم إلى 10 سنوات بحسب معلومات سابقة',
        NULL,
        NULL,
        'يُرجى تأكيد الموقع والتشغيل والخدمات مباشرة مع المركز.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        5,
        'معلومات أولية عن نادي أطفال في المنطقة المركزية.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/6rc2jpXvjPUpjor88',
        'وجود خدمة رعاية الأطفال وشروط الاستقبال يحتاجان تأكيدًا من الفندق.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        6,
        'مركز ضيافة أطفال مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/Fx4aVQYLbmNPBkL16',
        'يُرجى التأكد من أن رابط الخريطة يخص فرع العزيزية، وتأكيد التشغيل الحالي.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        7,
        'مركز ضيافة أطفال مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/fZKReY8gqFW2mKdq8',
        'يُرجى تأكيد الأعمار والرسوم وساعات العمل والتوافر.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        8,
        'روضة ومركز رعاية أطفال ضمن قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/y5hDU3qLSrsHFtnDA',
        'يُرجى تأكيد خدمات الضيافة المؤقتة والتوافر.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        9,
        'مركز ضيافة أطفال مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/WRFUZCsn5yjauRBu9',
        'يُرجى تأكيد التشغيل الحالي والخدمات المتاحة.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        10,
        'مركز ضيافة أطفال مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/kbxbwMgBghubSJhL8',
        'يُرجى تأكيد أن الموقع يخص فرع الزايدي وتأكيد التشغيل الحالي.',
        '0547137949'
    FROM DUAL

    UNION ALL SELECT
        11,
        'مركز ضيافة أطفال مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/KoU2cPBYfYnMbt8F6',
        'لم يتوفر بريد إلكتروني. يُرجى تأكيد مطابقة اسم المركز وفرعه لرابط الخريطة.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        12,
        'مركز ضيافة أطفال مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/zgbf27TJ3m1SahtJ9',
        'يُرجى تأكيد التشغيل الحالي والخدمات المتاحة.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        13,
        'مركز ضيافة أطفال مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/ZsUe9thReF1piRCj8',
        'يُرجى تأكيد أن موقع الخريطة يطابق فرع المركز المشارك.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        14,
        'مركز ضيافة أطفال مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/BhLqi4m5pFhTDUaBA',
        'يُرجى تأكيد ساعات العمل والرسوم والأعمار.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        15,
        'مركز مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/2kSMgDxvoypSFyf38',
        'يُرجى تأكيد توفر خدمة ضيافة الأطفال ومطابقة الفرع لرابط الخريطة.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        16,
        'مركز ضيافة أطفال مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/vgmWSDvMq5or5Cg9A',
        'يُرجى تأكيد أن رابط الخريطة يخص فرع الإسكان، وليس فرعًا آخر.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        17,
        'مركز ضيافة أطفال مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/mPkx7aeR9CLHSZL37',
        'يُرجى تأكيد أن رابط الخريطة يخص فرع الإسكان.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        18,
        'مركز مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/vM47XD6Bo6r2htRn9',
        'يُرجى تأكيد الاسم الرسمي للمركز وتوفر خدمات ضيافة الأطفال.',
        NULL
    FROM DUAL

    UNION ALL SELECT
        19,
        'مركز مشارك في قائمة مراكز حج 1447هـ.',
        NULL,
        NULL,
        'https://maps.app.goo.gl/4bh7cMF7W64Sz4aD8',
        'يُرجى تأكيد خدمات ضيافة الأطفال وساعات العمل والتوافر.',
        '0561040904'
    FROM DUAL

) src

ON (n.NURSERY_ID = src.id)

WHEN MATCHED THEN UPDATE SET

    n.DESCRIPTION = src.description,

    n.AGE_RANGE = COALESCE(src.age_range, n.AGE_RANGE),

    n.SERVICE_FEE_TYPE = COALESCE(src.fee, n.SERVICE_FEE_TYPE),

    n.MAP_URL = COALESCE(src.map_url, n.MAP_URL),

    n.STATUS_NOTE = src.status_note,

    n.PHONE_NUMBER =
        CASE
            WHEN src.extra_phone IS NOT NULL
            THEN n.PHONE_NUMBER || ' - ' || src.extra_phone
            ELSE n.PHONE_NUMBER
        END;