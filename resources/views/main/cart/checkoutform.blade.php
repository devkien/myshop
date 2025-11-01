<!-- resources/views/main/cart/checkout.blade.php -->
@extends('main.master')
@section('content')
    <h1 class="text-center mt-2 mb-4 fw-bold text-danger">Thanh toán đơn hàng</h1>
    <div class="container" style="max-width: 900px; margin-bottom: 60px;">
        <!-- Thông tin người đặt hàng -->
        <div class="card mb-4 shadow rounded-4">
            <div class="card-header bg-danger text-white rounded-top-4 fw-bold fs-5"><i class="bi bi-person"></i> Thông tin người đặt hàng
            </div>
            <div class="card-body">
                <div class="row mb-2">
                    <div class="col-md-4"><strong>Họ tên:</strong></div>
                    <div class="col-md-8">{{ $cart->user->name }}</div>
                </div>
                <div class="row mb-2">
                    <div class="col-md-4"><strong>Số điện thoại:</strong></div>
                    <div class="col-md-8">{{ $cart->user->phone_number }}</div>
                </div>
                <div class="row mb-2">
                    <div class="col-md-4"><strong>Địa chỉ:</strong></div>
                    <div class="col-md-8">{{ $cart->user->address }}</div>
                </div>
            </div>
        </div>
        <form action="{{ route('main.cart.checkout') }}" method="POST">
            @csrf
            <div class="card shadow-lg border-0 rounded-4 mb-4">
                <div class="card-header bg-danger text-white text-center rounded-top-4 fw-bold fs-5">
                    <i class="bi bi-bag-check"></i> Sản phẩm trong đơn hàng
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table align-middle mb-0 table-hover table-bordered">
                            <thead class="table-light text-center align-middle">
                                <tr>
                                    <th scope="col">Ảnh</th>
                                    <th class="text-wrap" style="width: 15rem;">Tên sản phẩm</th>
                                    <th>Mã SP</th>
                                    <th>Model</th>
                                    <th>Hãng</th>
                                    <th>Giá</th>
                                    <th>Số lượng</th>
                                    <th>Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($cart->items as $item)
                                    <tr class="align-middle text-center">
                                        <td><img style="max-width:80px; max-height:80px"
                                                src="{{ asset($item->product->image_link) }}" class="rounded-3 border border-2"
                                                alt="{{ $item->product->model }}" /></td>
                                        <td class="fw-semibold">{{ $item->product->name }}</td>
                                        <td><span class="badge bg-danger">#{{ $item->product->id }}</span></td>
                                        <td>{{ $item->product->model }}</td>
                                        <td>{{ $item->product->brand->name }}</td>
                                        <td class="text-danger fw-bold">
                                            {{ number_format($item->product->price, 0, ',', '.') }}₫
                                        </td>
                                        <td>{{ $item->quantity }}</td>
                                        <td class="fw-bold text-danger">
                                            {{ number_format($item->product->price * $item->quantity, 0, ',', '.') }}₫
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td colspan="7" class="text-end fw-bold">Tổng cộng:</td>
                                    <td class="text-end text-danger fw-bold">
                                        {{ number_format($cart->items->sum(function($item){return $item->product->price * $item->quantity;}), 0, ',', '.') }}₫
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>
            <!-- Thông tin người nhận hàng -->
            <div class="card mb-4 shadow rounded-4">
                <div class="card-header bg-dark text-white rounded-top-4 fw-bold fs-5"><i class="bi bi-truck"></i> Thông tin người nhận hàng
                </div>
                <div class="card-body">
                    <div class="form-group mb-2">
                        <label for="receiver_name" class="mb-2">Người nhận hàng:</label>
                        <textarea name="receiver_name" class="form-control rounded-3">{{ $cart->user->name }}</textarea>
                    </div>
                    <div class="form-group mb-2">
                        <label for="receiver_phone" class="mb-2">Số điện thoại:</label>
                        <textarea name="receiver_phone" class="form-control rounded-3">{{ $cart->user->phone_number }}</textarea>
                    </div>
                    <div class="form-group mb-2">
                        <label for="receiver_address" class="mb-2">Địa chỉ nhận hàng:</label>
                        <textarea name="receiver_address" class="form-control rounded-3">{{ $cart->user->address }}</textarea>
                    </div>
                </div>
            </div>
            <div class="form-group mb-2">
                <label for="payment_method" class="mb-2 fw-bold">Phương thức thanh toán:</label>
                <select class="form-control rounded-3" id="payment_method" name="payment_method" required>
                    <option value="cod">Thanh toán khi nhận hàng</option>
                    <option value="bank_transfer">Chuyển khoản</option>
                </select>
            </div>
            <button class="btn btn-danger mt-3 mb-3 w-100 fw-bold rounded-pill fs-5" type="submit">
                <i class="bi bi-credit-card"></i> Tiến hành thanh toán
            </button>
        </form>
    </div>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        .card-header.bg-danger {
            background: linear-gradient(90deg, #e52d27 0%, #b31217 100%) !important;
            box-shadow: 0 2px 8px 0 rgba(229,45,39,0.08);
        }

        .card-header.bg-dark {
            background: #222 !important;
            color: #fff !important;
        }

        .btn-danger {
            background: linear-gradient(90deg, #e52d27 0%, #b31217 100%) !important;
            border: none;
        }

        .btn-danger:hover {
            background: #b31217 !important;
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

        .card {
            border-radius: 1.5rem !important;
        }

        textarea.form-control {
            min-height: 38px;
        }
    </style>
@endsection
