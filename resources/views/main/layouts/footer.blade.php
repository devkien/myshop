<?php
use App\Models\Footer;
$footer = Footer::where('id', 1)->first();
?>


<footer class="container-fluid footer">
    <div class="row text-white py-5 px-3">
        <div class="col-md-3 mb-4">
            <h3>Thông tin công ty</h3>
            <ul>
                @if ($footer->address)
                    <li>Địa chỉ: <a href="#">{{ $footer->address }}</a></li>
                @endif
                @if ($footer->email)
                    <li>Email: <a href="mailto:{{ $footer->email }}">{{ $footer->email }}</a></li>
                @endif
                @if ($footer->hotline1)
                    <li>Hotline 1: <a href="tel:{{ $footer->hotline1 }}">{{ $footer->hotline1 }}</a></li>
                @endif
                {{-- Thêm các hotline khác tương tự --}}
            </ul>
        </div>

        <div class="col-md-3 mb-4">
            <h3>Đường dẫn tắt</h3>
            <ul>
                <li><a href="{{ route('main.products.list-all-products') }}">Tất cả sản phẩm</a></li>
                <li><a href="{{ route('main.articles.list-all-articles') }}">Tin tức</a></li>
            </ul>
        </div>

        <div class="col-md-3 mb-4">
            <h3>Chính sách</h3>
            <ul>
                <li><a href="{{ route('main.policies.servicePolicy') }}">Điều khoản dịch vụ</a></li>
                <li><a href="{{ route('main.policies.returnPolicy') }}">Chính sách đổi trả</a></li>
                <li><a href="{{ route('main.policies.securePolicy') }}">Chính sách bảo mật</a></li>
            </ul>
        </div>

        <div class="col-md-3 mb-4">
            <h3>Mạng xã hội</h3>
            <ul>
                <li><a href="{{ $footer->link_instagram ?? '#' }}">Instagram</a></li>
                <li><a href="{{ $footer->link_facebook ?? '#' }}">Facebook</a></li>
                <li><a href="{{ $footer->link_tiktok ?? '#' }}">TikTok</a></li>
            </ul>
        </div>
    </div>
    <div class="copyright">
        © 2025 Developed by Đàm Trung Kiên
    </div>
</footer>
