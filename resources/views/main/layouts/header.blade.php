<?php
use App\Models\Catalog;
use App\Models\Brand;
use App\Models\Image;
use App\Models\Footer;

$footer = Footer::where('id', 1)->first();

$logo = Image::where('group', 1)->first();
$main_catalogs = Catalog::where('parent_id', 0)->with('children.children')->get();
$brands = Brand::all();
?>

<header class="container-fluid">
    <!-- Top Nav -->
    <div class="col-12 bg-custom py-2 d-md-block d-none">
        <div class="row">
            <div class="col-auto me-auto">
                <ul class="qa-top-nav">
                    <li>
                        <a href="tel:{{ $footer->hotline1 }}">{{ $footer->hotline1 }}</a>
                    </li>
                    <li>
                        {{-- <a href="tel:{{ $footer->hotline2 }}">{{ $footer->hotline2 }}</a> --}}
                        <a href="">Giao hàng hỏa tốc 4 tiếng</a>
                    </li>
                    <li>
                        {{-- <a href="tel:{{ $footer->hotline3 }}">{{ $footer->hotline3 }}</a> --}}
                        <a href="">Chương trình thành viên</a>
                    </li>
                    <li>
                        {{-- <a href="tel:{{ $footer->hotline4 }}">{{ $footer->hotline4 }}</a> --}}
                        <a href="">Hệ thống 200 cửa hàng</a>
                    </li>
                </ul>
            </div>

            <div class="col-auto">
                @if (Auth::guard('web')->check())
                    <ul class="qa-top-nav">
                        <li>
                            <a href="#">Xin chào {{ auth()->guard('web')->user()->name }}</a>
                        </li>
                        <li>
                            <a href="{{ route('main.auth.edit') }}">
                                Thông tin cá nhân
                            </a>

                        </li>
                        <li>
                            <a href="{{ route('main.auth.logout') }}">
                                Đăng xuất
                            </a>

                        </li>

                    </ul>
                @else
                    <ul class="qa-top-nav">
                        <li>
                            <a href="{{ route('main.auth.register') }}">Đăng Ký</a>
                        </li>
                        <li>
                            <a href="{{ route('main.auth.login') }}">Đăng nhập</a>
                        </li>
                    </ul>
                @endif
            </div>

        </div>
    </div>
    <!-- Top Nav -->

    <!-- Top Nav Mobile-->

    <div class="container-fluid qa-top-nav-mobile bg-danger d-lg-none d-md-none d-sm-block py-2">
        <div class="row align-items-center justify-content-center">
            <div class="col-12 text-center">
                <div class="mb-1" style="font-size:1rem; color:#fff; font-weight:500;">
                    012.345.6789 &nbsp; 012.345.6789<br />
                    012.345.6789 &nbsp; 012.345.6789
                </div>
            </div>
            <div class="col-12 text-center">
                @if (Auth::guard('web')->check())
                    <div class="d-flex flex-column align-items-center gap-1">
                        <span style="color:#fff; font-size:1rem; font-weight:600;">Xin chào {{ auth()->guard('web')->user()->name }}</span>
                        <div class="d-flex flex-row justify-content-center gap-2">
                            <a href="{{ route('main.auth.edit') }}" class="text-white text-decoration-underline">Quản lý thông tin</a>
                            <span class="text-white">|</span>
                            <a href="{{ route('main.auth.logout') }}" class="text-white text-decoration-underline">Đăng xuất</a>
                        </div>
                    </div>
                @else
                    <div class="d-flex flex-row justify-content-center gap-2">
                        <a href="{{ route('main.auth.register') }}" class="text-white text-decoration-underline">Đăng Ký</a>
                        <span class="text-white">|</span>
                        <a href="{{ route('main.auth.login') }}" class="text-white text-decoration-underline">Đăng nhập</a>
                    </div>
                @endif
            </div>
        </div>
    </div>
    <!-- Top Nav -->

    <!-- Header -->
    <div class="col-12 bg-white pt-3">
        <div class="row">
            <!--Logo-->
            <div class="col-lg-auto">
                <div class="qa-logo text-center text-lg-left">
                    <a href="{{ route('main.home') }}"><img src="{{ asset('/img/logo/' . $logo->image_link) }}"
                            class="" alt="dienmayquocanh.com" /></a>
                </div>
            </div>
            <!--Thanh tìm kiếm-->
            <div class="col-lg-5 mx-auto mt-4 mt-lg-0">

                <form method="GET" action="{{ route('main.search') }}">
                    <div class="form-group">
                        <div class="qa-search input-group">
                            <input type="text" name="search" class="form-control border-danger"
                                placeholder="Nhập từ khóa để tìm kiếm (ví dụ: lắp ráp, mô hình, balo, ...)" />
                            <button type="submit" class="btn btn-danger">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16"
                                    fill="currentColor" class="bi bi-search" viewBox="0 0 16 16">
                                    <path
                                        d="M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001q.044.06.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1 1 0 0 0-.115-.1zM12 6.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0" />
                                </svg>
                            </button>
                        </div>
                    </div>
                </form>
            </div>
            <!--Giỏ hàng-->
            <div class="col-lg-auto text-center text-lg-left header-item-holder">
                <a href="{{ route('main.cart.view') }}" class="qa-header-cart position-relative">
                    Giỏ hàng
                    <svg xmlns="http://www.w3.org/2000/svg" width="25" height="25" fill="currentColor"
                        class="bi bi-cart4" viewBox="0 0 16 16">
                        <path d="M0 2.5A.5.5 0 0 1 .5 2H2a.5.5 0 0 1 .485.379L2.89 4H14.5a.5.5 0 0 1 .485.621l-1.5 6A.5.5 0 0 1 13 11H4a.5.5 0 0 1-.485-.379L1.61 3H.5a.5.5 0 0 1-.5-.5M3.14 5l.5 2H5V5zM6 5v2h2V5zm3 0v2h2V5zm3 0v2h1.36l.5-2zm1.11 3H12v2h.61zM11 8H9v2h2zM8 8H6v2h2zM5 8H3.89l.5 2H5zm0 5a1 1 0 1 0 0 2 1 1 0 0 0 0-2m-2 1a2 2 0 1 1 4 0 2 2 0 0 1-4 0m9-1a1 1 0 1 0 0 2 1 1 0 0 0 0-2m-2 1a2 2 0 1 1 4 0 2 2 0 0 1-4 0" />
                    </svg>
                    <span id="cart-count" class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" style="font-size:0.85rem; min-width:22px;{{ session('cart_count', 0) == 0 ? 'display:none;' : '' }}">{{ session('cart_count', 0) }}</span>
                </a>
                <a href="{{ route('main.orders.all-orders') }}" class="qa-header-cart">
                    Đơn hàng
                    <svg xmlns="http://www.w3.org/2000/svg" width="25" height="25" fill="currentColor"
                        class="bi bi-receipt" viewBox="0 0 16 16">
                        <path
                            d="M1.92.506a.5.5 0 0 1 .434.14L3 1.293l.646-.647a.5.5 0 0 1 .708 0L5 1.293l.646-.647a.5.5 0 0 1 .708 0L7 1.293l.646-.647a.5.5 0 0 1 .708 0L9 1.293l.646-.647a.5.5 0 0 1 .708 0l.646.647.646-.647a.5.5 0 0 1 .708 0l.646.647.646-.647a.5.5 0 0 1 .801.13l.5 1A.5.5 0 0 1 15 2v12a.5.5 0 0 1-.053.224l-.5 1a.5.5 0 0 1-.8.13L13 14.707l-.646.647a.5.5 0 0 1-.708 0L11 14.707l-.646.647a.5.5 0 0 1-.708 0L9 14.707l-.646.647a.5.5 0 0 1-.708 0L7 14.707l-.646.647a.5.5 0 0 1-.708 0L5 14.707l-.646.647a.5.5 0 0 1-.708 0L3 14.707l-.646.647a.5.5 0 0 1-.801-.13l-.5-1A.5.5 0 0 1 1 14V2a.5.5 0 0 1 .053-.224l.5-1a.5.5 0 0 1 .367-.27m.217 1.338L2 2.118v11.764l.137.274.51-.51a.5.5 0 0 1 .707 0l.646.647.646-.646a.5.5 0 0 1 .708 0l.646.646.646-.646a.5.5 0 0 1 .708 0l.646.646.646-.646a.5.5 0 0 1 .708 0l.646.646.646-.646a.5.5 0 0 1 .708 0l.509.509.137-.274V2.118l-.137-.274-.51.51a.5.5 0 0 1-.707 0L12 1.707l-.646.647a.5.5 0 0 1-.708 0L10 1.707l-.646.647a.5.5 0 0 1-.708 0L8 1.707l-.646.647a.5.5 0 0 1-.708 0L6 1.707l-.646.647a.5.5 0 0 1-.708 0L4 1.707l-.646.647a.5.5 0 0 1-.708 0z" />
                        <path
                            d="M3 4.5a.5.5 0 0 1 .5-.5h6a.5.5 0 1 1 0 1h-6a.5.5 0 0 1-.5-.5m0 2a.5.5 0 0 1 .5-.5h6a.5.5 0 1 1 0 1h-6a.5.5 0 0 1-.5-.5m0 2a.5.5 0 0 1 .5-.5h6a.5.5 0 1 1 0 1h-6a.5.5 0 0 1-.5-.5m0 2a.5.5 0 0 1 .5-.5h6a.5.5 0 0 1 0 1h-6a.5.5 0 0 1-.5-.5m8-6a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 0 1h-1a.5.5 0 0 1-.5-.5m0 2a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 0 1h-1a.5.5 0 0 1-.5-.5m0 2a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 0 1h-1a.5.5 0 0 1-.5-.5m0 2a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 0 1h-1a.5.5 0 0 1-.5-.5" />
                    </svg>
                </a>
            </div>
        </div>

        <!-- Nav -->
        <div class="row qa-navbar-categories" id="category-to-sticky">
            <nav class="navbar navbar-expand-lg bg-danger-subtle col-12">
                <!-- Navbar toggler button -->

                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav"
                    aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse" id="mainNav">
                    <ul class="navbar-nav mx-auto mt-2 mt-lg-0">
                        <li class="nav-item active">
                            <a class="nav-link" href="{{ route('main.home') }}">Trang chủ</a>
                        </li>
                        <li class="nav-item active">
                            <a class="nav-link" href="{{ route('main.blog') }}">Blog</a>
                        </li>
                        @if (count($main_catalogs) > 0)
                            @foreach ($main_catalogs as $main_catalog)
                                @if ($main_catalog->id != 0 && $main_catalog->children->isEmpty())
                                    <li class="nav-item dropdown">
                                        <a class="nav-link "
                                            href="{{ route('main.products.list-no-brand', $main_catalog->id) }}">{{ $main_catalog->catalog_name }}</a>

                                        <div class="dropdown-menu">
                                            @if (count($brands) > 0)
                                                @foreach ($brands as $brand)
                                                    @if ($brand->id != 0)
                                                        <a class="dropdown-item"
                                                            href="{{ route('main.products.list-with-brand', ['catalog_id' => $main_catalog->id, 'brand_id' => $brand->id]) }}">
                                                            <!--href="route('',gửi id brand và gửi id catalog_id sau đó select product where id và id)"-->
                                                            {{ $main_catalog->catalog_name }} {{ $brand->name }}
                                                        </a>
                                                    @endif
                                                @endforeach
                                            @endif
                                        </div>

                                    </li>
                                @endif

                                @if ($main_catalog->id != 0 && $main_catalog->children->isEmpty() == false)
                                    <li class="nav-item dropdown">
                                        <a class="nav-link d-flex align-items-center" href="#"
                                            id="navbarDropdown{{ $main_catalog->id }}" role="button"
                                            data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                            {{ $main_catalog->catalog_name }}
                                            <i class="bi bi-caret-down-fill ms-1"></i>
                                            <!-- Icon mũi tên chỉ xuống cho menu cấp 1 -->
                                        </a>
                                        <div class="dropdown-menu mega-menu"
                                            aria-labelledby="navbarDropdown{{ $main_catalog->id }}">
                                            @foreach ($main_catalog->children as $child)
                                                <div class="dropdown-submenu">
                                                    <a class="dropdown-item"
                                                        href="{{ route('main.products.list-no-brand', ['catalog' => $child->id]) }}">
                                                        {{ $child->catalog_name }}
                                                    </a>
                                                    @if ($child->children && $child->children->count() > 0)
                                                        <ul class="dropdown-menu">
                                                            @foreach ($child->children as $subchild)
                                                                <li>
                                                                    <a class="dropdown-item"
                                                                        href="{{ route('main.products.list-no-brand', ['catalog' => $subchild->id]) }}">
                                                                        {{ $subchild->catalog_name }}
                                                                    </a>
                                                                </li>
                                                            @endforeach
                                                        </ul>
                                                    @endif
                                                </div>
                                            @endforeach
                                        </div>
                                    </li>
                                @endif
                            @endforeach
                        @endif
                        <li class="nav-item active">
                            <a class="nav-link" href="#">Khuyến mãi</a>
                        </li>
                        <li class="nav-item active">
                            <a class="nav-link" href="{{ route('main.articles.list-all-articles') }}">Tin tức</a>
                        </li>
                    </ul>
                </div>
            </nav>
        </div>
        <!-- Nav -->
    </div>
    <!-- Header -->
</header>

<style>
    /* Dropdown cấp 3 */
    .dropdown-submenu {
        position: relative;
    }

    .dropdown-submenu>.dropdown-menu {
        top: 0;
        left: 100%;
        margin-top: -1px;
        display: none;
        position: absolute;
    }

    .dropdown-submenu:hover>.dropdown-menu {
        display: block;
    }

    .mega-menu {
        position: absolute;
        left: 0;
        right: 0;
        width: max-content;
        min-width: 220px;
    }

    /* Chỉ hiển thị 1 icon mũi tên ở menu cấp 1 */
    .navbar-nav>.dropdown>.dropdown-toggle .bi-caret-down-fill+.bi-caret-down-fill {
        display: none !important;
    }

    .qa-header-cart .badge {
        pointer-events: none;
        z-index: 10;
    }
</style>

<script>
    document.querySelectorAll('.dropdown-submenu').forEach(function(element) {
        element.addEventListener('mouseenter', function(e) {
            var submenu = this.querySelector('.dropdown-menu');
            if (submenu) submenu.style.display = 'block';
        });
        element.addEventListener('mouseleave', function(e) {
            var submenu = this.querySelector('.dropdown-menu');
            if (submenu) submenu.style.display = 'none';
        });
    });

    // Cập nhật số lượng giỏ hàng khi thêm/xóa sản phẩm (AJAX)
    document.addEventListener('DOMContentLoaded', function() {
        window.updateCartCount = function(count) {
            var badge = document.getElementById('cart-count');
            if (parseInt(count) > 0) {
                badge.textContent = count;
                badge.style.display = '';
            } else {
                badge.textContent = '';
                badge.style.display = 'none';
            }
        }
    });
</script>

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
