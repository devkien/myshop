@extends('main.master')
@section('content')
    <?php
    use App\Models\Image;
    
    $slider_images = Image::where('group', 2)->get();
    $long_images = Image::where('group', 3)->get();
    ?>
    <!-- Nội dung chính -->
    <main class="row bg-light">
        <!--Slider cho banner-->
        <div class="slider container mb-4 mt-2 rounded-4 shadow overflow-hidden p-0">
            <div id="carouselExampleIndicators" class="carousel slide" data-bs-ride="carousel">
                <div class="carousel-indicators">
                    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active"
                        aria-current="true" aria-label="Slide 1"></button>
                    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1"
                        aria-label="Slide 2"></button>
                    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2"
                        aria-label="Slide 3"></button>
                </div>
                <div class="carousel-inner">
                    @if (count($slider_images) > 0)
                        @foreach ($slider_images as $index => $slider_image)
                            <div class="carousel-item @if ($index == 0) active @endif">
                                <img src="{{ asset('/img/slider-banner/' . $slider_image->image_link) }}"
                                    class="d-block w-100 img-fluid" style="object-fit:cover; max-height:420px;"
                                    alt="Banner" />
                            </div>
                        @endforeach
                    @endif
                </div>
                <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators"
                    data-bs-slide="prev">
                    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Trước</span>
                </button>
                <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators"
                    data-bs-slide="next">
                    <span class="carousel-control-next-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Sau</span>
                </button>
            </div>
        </div>
        <!--Slider cho banner-->

        <!-- Ưu Đãi Độc Quyền Website -->
        <section class="col-12 mt-2 mb-4">
            <div class="container bg-warning-subtle border border-dark rounded-4 shadow-sm">
                <div class="col-12 py-3">
                    <div class="row">
                        <div
                            class="col-12 text-center bg-secondary-subtle text-dark border-top border-bottom border-dark mb-2 p-1 rounded-top-4">
                            <h2 class="fw-bold text-uppercase">Ưu Đãi Độc Quyền Website</h2>
                        </div>
                    </div>
                    <div class="container">
                        <div class="qa-home-product d-flex flex-wrap justify-content-center gap-3">
                            @if (count($sitePromos) > 0)
                                @foreach ($sitePromos as $sitePromo)
                                    <div
                                        class="card mx-2 border-0 shadow-sm col-6 col-sm-6 col-md-4 col-lg-3 col-xl-2 product-card-hover">
                                        <a href="{{ route('main.products.show', $sitePromo->id) }}">
                                            <div class="text-center mt-1">
                                                <img src="{{ asset($sitePromo->image_link) }}"
                                                    class="img-fluid rounded-3 border-0 product-img-hover"
                                                    alt="{{ $sitePromo->name }}" />
                                            </div>
                                        </a>
                                        <div class="card-body p-2">
                                            <a class="mt-1 mb-1 text-decoration-none text-dark"
                                                href="{{ route('main.products.show', $sitePromo->id) }}">
                                                <h5 class="card-title text-truncate mb-1">{{ $sitePromo->name }}</h5>
                                            </a>
                                            <div class="mb-1"><span class="badge bg-info text-dark">Mã:
                                                    #{{ $sitePromo->id }}</span></div>
                                            <span
                                                class="product-price-old text-secondary"><del>{{ number_format($sitePromo->old_price, 0, ',', '.') }}</del></span>
                                            <br />
                                            <span
                                                class="product-price text-danger fw-bold">{{ number_format($sitePromo->price, 0, ',', '.') }}</span><br>
                                            <form class="add-to-cart-form mt-2">
                                                @csrf
                                                <input type="number" value="1" name="quantity" hidden>
                                                <input type="number" value="{{ $sitePromo->id }}" name="product_id" hidden>
                                                <button type="submit"
                                                    class="btn btn-outline-dark btn-sm w-100 qa-add-to-cart-btn rounded-pill">
                                                    <i class="bi bi-cart-plus"></i> Thêm vào giỏ
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                @endforeach
                            @else
                                <p>Đang cập nhật</p>
                            @endif
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- Ưu Đãi Độc Quyền Website -->

        <!--Long banner-->
        @if ($long_images->has(0))
            <div class="container-fluid mb-4">
                <img src="{{ asset('/img/long-banner/' . $long_images->get(0)->image_link) }}"
                    class="img-fluid rounded-4 shadow" />
            </div>
        @endif

        <!-- Danh mục HOT -->
        <section class="col-12 mt-2 mb-4">
            <div class="container bg-primary-subtle border border-dark rounded-4 shadow-sm">
                <div class="col-12 py-3">
                    <div class="row">
                        <div
                            class="col-12 text-center bg-secondary-subtle text-dark border-top border-bottom border-dark mb-2 p-1 rounded-top-4">
                            <h2 class="fw-bold text-uppercase">Danh mục HOT</h2>
                        </div>
                    </div>
                    <div class="container">
                        <div class="qa-home-product d-flex flex-wrap justify-content-center gap-3">
                            @if (count($trendingCategories) > 0)
                                @foreach ($trendingCategories as $trendingCategorie)
                                    <div
                                        class="card mx-2 border-0 shadow-sm col-6 col-sm-6 col-md-4 col-lg-3 col-xl-2 product-card-hover">
                                        <a href="{{ route('main.products.show', $trendingCategorie->id) }}">
                                            <div class="text-center mt-1">
                                                <img src="{{ asset($trendingCategorie->image_link) }}"
                                                    class="img-fluid rounded-3 border-0 product-img-hover"
                                                    alt="{{ $trendingCategorie->name }}" />
                                            </div>
                                        </a>
                                        <div class="card-body p-2">
                                            <a class="mt-1 mb-1 text-decoration-none text-dark"
                                                href="{{ route('main.products.show', $trendingCategorie->id) }}">
                                                <h5 class="card-title text-truncate mb-1">{{ $trendingCategorie->name }}
                                                </h5>
                                            </a>
                                            <div class="mb-1"><span class="badge bg-info text-dark">Mã:
                                                    #{{ $trendingCategorie->id }}</span></div>
                                            <span
                                                class="product-price-old text-secondary"><del>{{ number_format($trendingCategorie->old_price, 0, ',', '.') }}</del></span>
                                            <br />
                                            <span
                                                class="product-price text-danger fw-bold">{{ number_format($trendingCategorie->price, 0, ',', '.') }}</span><br>
                                            <form class="add-to-cart-form mt-2">
                                                @csrf
                                                <input type="number" value="1" name="quantity" hidden>
                                                <input type="number" value="{{ $trendingCategorie->id }}"
                                                    name="product_id" hidden>
                                                <button type="submit"
                                                    class="btn btn-outline-dark btn-sm w-100 qa-add-to-cart-btn rounded-pill">
                                                    <i class="bi bi-cart-plus"></i> Thêm vào giỏ
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                @endforeach
                            @else
                                <p>Đang cập nhật</p>
                            @endif
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- Danh mục HOT -->

        <!--Long banner-->
        @if ($long_images->has(1))
            <div class="container-fluid mb-4">
                <img src="{{ asset('/img/long-banner/' . $long_images->get(1)->image_link) }}"
                    class="img-fluid rounded-4 shadow" />
            </div>
        @endif

        <!-- Hàng Mới Về - Bé Thích Mê -->
        <section class="col-12 mt-2 mb-4">
            <div class="container bg-success-subtle border border-dark rounded-4 shadow-sm">
                <div class="col-12 py-3">
                    <div class="row">
                        <div
                            class="col-12 text-center bg-secondary-subtle text-dark border-top border-bottom border-dark mb-2 p-1 rounded-top-4">
                            <h2 class="fw-bold text-uppercase">Hàng Mới Về - Bé Thích Mê</h2>
                        </div>
                    </div>
                    <div class="container">
                        <div class="qa-home-product d-flex flex-wrap justify-content-center gap-3">
                            @if (count($newForKids) > 0)
                                @foreach ($newForKids as $newForKid)
                                    <div
                                        class="card mx-2 border-0 shadow-sm col-6 col-sm-6 col-md-4 col-lg-3 col-xl-2 product-card-hover">
                                        <a href="{{ route('main.products.show', $newForKid->id) }}">
                                            <div class="text-center mt-1">
                                                <img src="{{ asset($newForKid->image_link) }}"
                                                    class="img-fluid rounded-3 border-0 product-img-hover"
                                                    alt="{{ $newForKid->name }}" />
                                            </div>
                                        </a>
                                        <div class="card-body p-2">
                                            <a class="mt-1 mb-1 text-decoration-none text-dark"
                                                href="{{ route('main.products.show', $newForKid->id) }}">
                                                <h5 class="card-title text-truncate mb-1">{{ $newForKid->name }}</h5>
                                            </a>
                                            <div class="mb-1"><span class="badge bg-info text-dark">Mã:
                                                    #{{ $newForKid->id }}</span></div>
                                            <span
                                                class="product-price-old text-secondary"><del>{{ number_format($newForKid->old_price, 0, ',', '.') }}</del></span>
                                            <br />
                                            <span
                                                class="product-price text-danger fw-bold">{{ number_format($newForKid->price, 0, ',', '.') }}</span><br>
                                            <form class="add-to-cart-form mt-2">
                                                @csrf
                                                <input type="number" value="1" name="quantity" hidden>
                                                <input type="number" value="{{ $newForKid->id }}" name="product_id"
                                                    hidden>
                                                <button type="submit"
                                                    class="btn btn-outline-dark btn-sm w-100 qa-add-to-cart-btn rounded-pill">
                                                    <i class="bi bi-cart-plus"></i> Thêm vào giỏ
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                @endforeach
                            @else
                                <p>Đang cập nhật</p>
                            @endif
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- Hàng Mới Về - Bé Thích Mê-->

        <!--Long banner-->
        @if ($long_images->has(2))
            <div class="container-fluid mb-4">
                <img src="{{ asset('/img/long-banner/' . $long_images->get(2)->image_link) }}"
                    class="img-fluid rounded-4 shadow" />
            </div>
        @endif

        <!-- Săn deal giá sốc -->
        <section class="col-12 mt-2 mb-4">
            <div class="container bg-info-subtle border border-dark rounded-4 shadow-sm">
                <div class="col-12 py-3">
                    <div class="row">
                        <div
                            class="col-12 text-center bg-secondary-subtle text-dark border-top border-bottom border-dark mb-2 p-1 rounded-top-4">
                            <h2 class="fw-bold text-uppercase">Săn deal giá sốc</h2>
                        </div>
                    </div>
                    <div class="container">
                        <div class="qa-home-product d-flex flex-wrap justify-content-center gap-3">
                            @if (count($shockDeals) > 0)
                                @foreach ($shockDeals as $shockDeals)
                                    <div
                                        class="card mx-2 border-0 shadow-sm col-6 col-sm-6 col-md-4 col-lg-3 col-xl-2 product-card-hover">
                                        <a href="{{ route('main.products.show', $shockDeals->id) }}">
                                            <div class="text-center mt-1">
                                                <img src="{{ asset($shockDeals->image_link) }}"
                                                    class="img-fluid rounded-3 border-0 product-img-hover"
                                                    alt="{{ $shockDeals->name }}" />
                                            </div>
                                        </a>
                                        <div class="card-body p-2">
                                            <a class="mt-1 mb-1 text-decoration-none text-dark"
                                                href="{{ route('main.products.show', $shockDeals->id) }}">
                                                <h5 class="card-title text-truncate mb-1">{{ $shockDeals->name }}</h5>
                                            </a>
                                            <div class="mb-1"><span class="badge bg-info text-dark">Mã:
                                                    #{{ $shockDeals->id }}</span></div>
                                            <span
                                                class="product-price-old text-secondary"><del>{{ number_format($shockDeals->old_price, 0, ',', '.') }}</del></span>
                                            <br />
                                            <span
                                                class="product-price text-danger fw-bold">{{ number_format($shockDeals->price, 0, ',', '.') }}</span><br>
                                            <form class="add-to-cart-form mt-2">
                                                @csrf
                                                <input type="number" value="1" name="quantity" hidden>
                                                <input type="number" value="{{ $shockDeals->id }}" name="product_id"
                                                    hidden>
                                                <button type="submit"
                                                    class="btn btn-outline-dark btn-sm w-100 qa-add-to-cart-btn rounded-pill">
                                                    <i class="bi bi-cart-plus"></i> Thêm vào giỏ
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                @endforeach
                            @else
                                <p>Đang cập nhật</p>
                            @endif
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- Săn deal giá sốc-->
    </main>
    <!-- Nội dung chính -->

    <!--Long banner-->
    @if ($long_images->has(3))
        <div class="container-fluid mb-4">
            <img src="{{ asset('/img/long-banner/' . $long_images->get(3)->image_link) }}"
                class="img-fluid rounded-4 shadow" />
        </div>
    @endif


    <!--Thêm vào giỏ-->
    @include('main.partials.cart_toast')
    <script src="{{ asset('js/add-to-cart.js') }}"></script>

    <!-- Custom CSS cho giao diện chuyên nghiệp hơn -->
    <style>
        .product-card-hover {
            transition: box-shadow 0.2s, transform 0.2s;
        }

        .product-card-hover:hover {
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.18);
            transform: translateY(-6px) scale(1.03);
            border: 1.5px solid #dc3545;
            z-index: 2;
        }

        .product-img-hover {
            transition: transform 0.2s;
        }

        .product-card-hover:hover .product-img-hover {
            transform: scale(1.07) rotate(-2deg);
        }

        .product-price-old {
            font-size: 0.95rem;
            color: #888;
        }

        .product-price {
            font-size: 1.15rem;
            color: #d90429;
        }

        .qa-home-product::-webkit-scrollbar {
            height: 8px;
        }

        .qa-home-product::-webkit-scrollbar-thumb {
            background: #e0e0e0;
            border-radius: 4px;
        }

        .qa-home-product {
            scrollbar-color: #e0e0e0 #fff;
            scrollbar-width: thin;
        }

        .card-title {
            font-size: 1.05rem;
            font-weight: 600;
        }

        .qa-add-to-cart-btn {
            font-size: 0.98rem;
            font-weight: 500;
            letter-spacing: 0.5px;
        }

        .rounded-4 {
            border-radius: 1.5rem !important;
        }

        .shadow-sm {
            box-shadow: 0 2px 8px 0 rgba(0, 0, 0, 0.08) !important;
        }

        .shadow {
            box-shadow: 0 4px 24px 0 rgba(0, 0, 0, 0.13) !important;
        }

        @media (max-width: 768px) {
            .product-card-hover {
                margin-bottom: 1.5rem;
            }

            .qa-home-product {
                gap: 0.5rem !important;
            }
        }
    </style>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
@endsection
