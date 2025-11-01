@extends('main.master')
@section('content')
    <h1 class="text-center mt-2 mb-2 ">---Giỏ hàng---</h1>
    <form action="{{ route('main.cart.showCheckoutForm') }}" class="text-center mt-2 mb-2" method="GET">
        @csrf
        <button class="btn btn-success" type="submit">Tiến hành thanh toán</button>
    </form>
    <div class="container">
        <div class="card shadow-lg border-0 rounded-4 my-4">
            <div class="card-header bg-danger text-white text-center rounded-top-4">
                <h2 class="mb-0">Giỏ hàng của bạn</h2>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table align-middle mb-0 table-hover table-bordered">
                        <thead class="table-light text-center align-middle">
                            <tr>
                                <th scope="col">Ảnh</th>
                                <th class="text-wrap" style="width: 15rem;">Tên</th>
                                <th>Model</th>
                                <th>Hãng</th>
                                <th>Giá</th>
                                <th>Số lượng</th>
                                <th>Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            @if ($cart && $cart->items->count() > 0)
                                @foreach ($cart->items as $item)
                                    <tr class="align-middle text-center">
                                        <td><img style="max-width:80px; max-height:80px"
                                                src="{{ asset($item->product->image_link) }}" class="rounded-3 border border-2"
                                                alt="{{ $item->product->model }}" /></td>
                                        <td class="fw-semibold">{{ $item->product->name }}</td>
                                        <td>{{ $item->product->model }}</td>
                                        <td>{{ $item->product->brand->name }}</td>
                                        <td class="text-danger fw-bold">
                                            {{ number_format($item->product->price, 0, ',', '.') }}₫
                                        </td>
                                        <td>{{ $item->quantity }}</td>
                                        <td>
                                            <form id="form-remove-{{ $item->id }}"
                                                action="{{ route('main.cart.remove', ['cart_item' => $item->id]) }}" method="POST"
                                                class="d-inline">
                                                @csrf
                                                @method('DELETE')
                                                <button type="submit" class="btn btn-danger btn-remove rounded-pill px-3"
                                                    data-cart-item-id="{{ $item->id }}">
                                                    <i class="bi bi-trash"></i> Xóa
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                @endforeach
                            @else
                                <tr>
                                    <td colspan="7" class="text-center text-secondary py-4">Giỏ hàng của bạn đang trống.</td>
                                </tr>
                            @endif
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    <form action="{{ route('main.cart.showCheckoutForm') }}" class="text-center mt-2 mb-2" method="GET">
        @csrf
        <button class="btn btn-success px-4 py-2 rounded-pill fw-bold" type="submit">Tiến hành thanh toán</button>
    </form>
    <script src="{{ asset('js/delete-from-cart.js') }}"></script>
    <!-- Custom CSS cho bảng giỏ hàng đẹp hơn -->
    <style>
        .card-header.bg-danger {
            background: linear-gradient(90deg, #e52d27 0%, #b31217 100%) !important;
            box-shadow: 0 2px 8px 0 rgba(229, 45, 39, 0.08);
        }

        .table th,
        .table td {
            vertical-align: middle !important;
        }

        .table th {
            background: #f8f9fa;
            font-weight: 700;
            font-size: 1.05rem;
        }

        .table td {
            font-size: 1.01rem;
        }

        .btn-remove {
            transition: background 0.2s, color 0.2s;
        }

        .btn-remove:hover {
            background: #b31217 !important;
            color: #fff !important;
        }

        .card {
            border-radius: 1.5rem !important;
        }
    </style>
@endsection
