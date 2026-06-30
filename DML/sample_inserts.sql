INSERT INTO docshare.user_master
(
    user_name,
    password,
    email,
    department,
    manager_id,
    sm_id,
    security_id
)
VALUES
(
    'John Smith',
    'abc123',
    'john.smith@docshare.com',
    'Engineering',
    NULL,
    NULL,
    NULL
),
(
    'Alice Johnson',
    'abc123',
    'alice.johnson@docshare.com',
    'Finance',
    1,
    NULL,
    NULL
),
(
    'Robert Brown',
    'abc123',
    'robert.brown@docshare.com',
    'Security',
    1,
    2,
    1
)(
    'Ted Brown',
    'abc123',
    'ted.brown@docshare.com',
    'Security',
    1,
    2,
    1
);