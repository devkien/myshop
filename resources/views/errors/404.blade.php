@extends('main.master')

@section('content')
<div class="container d-flex flex-column align-items-center justify-content-center" style="padding: 80px 0; min-height: 70vh;">
    <h1 class="display-1 fw-bold text-danger mb-2" style="letter-spacing: 2px;">404</h1>
    <h2 class="mb-3 fw-semibold text-dark">Oops! Không tìm thấy trang</h2>
    <p class="mb-4 text-muted fs-5">Trang bạn đang tìm kiếm không tồn tại hoặc đã bị di chuyển.<br>Hãy kiểm tra lại đường dẫn hoặc quay về trang chủ để tiếp tục mua sắm.</p>
    <a href="/" class="btn btn-danger rounded-pill px-5 py-3 shadow-sm fs-5"><i class="bi bi-house-door me-2"></i>Về trang chủ</a>
    <div class="mt-5">
        <a href="javascript:history.back()" class="text-decoration-underline text-secondary small"><i class="bi bi-arrow-left"></i> Quay lại trang trước</a>
    </div>
</div>
<style>
    .btn-danger {
        transition: background 0.2s, box-shadow 0.2s;
    }
    .btn-danger:hover {
        background: #b71c1c;
        box-shadow: 0 4px 24px rgba(252,58,69,0.12);
    }
</style>
@endsection
