INSERT INTO stores (
    store_name,
    address,
    phone,
    business_hours,
    created_at
) VALUES (
    '본사',
    '서울시 본사 주소',
    '02-0000-0000',
    '09:00~18:00',
    CURRENT_TIMESTAMP
);

INSERT INTO stores (
    store_name,
    address,
    phone,
    business_hours,
    created_at
) VALUES (
    '강남점',
    '서울시 강남구 테스트로 123',
    '02-1111-2222',
    '10:00~22:00',
    CURRENT_TIMESTAMP
);

INSERT INTO employees (
    store_id,
    login_id,
    password,
    name,
    role,
    status
) VALUES (
    1,
    'headadmin',
    '1234',
    '본사관리자',
    'HEAD_ADMIN',
    'ACTIVE'
);

INSERT INTO employees (
    store_id,
    login_id,
    password,
    name,
    role,
    status
) VALUES (
    2,
    'gangnamadmin',
    '1234',
    '강남점관리자',
    'STORE_ADMIN',
    'ACTIVE'
);

INSERT INTO categories (
    category_name,
    display_order
) VALUES (
    '아이스크림',
    1
);

INSERT INTO categories (
    category_name,
    display_order
) VALUES (
    '케이크',
    2
);

INSERT INTO categories (
    category_name,
    display_order
) VALUES (
    '음료',
    3
);