<?php
header('Content-Type: application/json');

$method = $_SERVER['REQUEST_METHOD'];
$body   = file_get_contents('php://input');

$response = [
    'status'   => 'ok',
    'method'   => $method,
    'hostname' => gethostname(),
    'php'      => phpversion(),
    'time'     => date('Y-m-d H:i:s'),
    'headers'  => getallheaders(),
    'body'     => $body !== '' ? json_decode($body, true) ?? $body : null,
];

http_response_code($method === 'DELETE' ? 200 : 200);
echo json_encode($response, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);
