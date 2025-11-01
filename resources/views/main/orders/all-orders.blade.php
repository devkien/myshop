@extends('main.master')

@section('content')
    <div class="container" style="margin-bottom: 60px; min-height: 33vh;">
        <h1 class="text-center mt-2 mb-4">Danh sách đơn hàng</h1>
        @if ($message = Session::get('success'))
            <div class="mt-4 alert alert-success">
                {{ $message }}
            </div>
            <script>
                document.addEventListener('DOMContentLoaded', function() {
                    if (typeof window.updateCartCount === 'function') {
                        window.updateCartCount(0);
                    }
                });
            </script>
        @endif
        @if ($orders->isEmpty())
            <p class="text-center">Bạn chưa có đơn hàng nào.</p>
        @else
            <div class="table-responsive rounded shadow-lg" style="background: #fff;">
                <table class="table table-bordered border-dark table-hover align-middle mb-0"
                    style="background: #fff; border-radius: 16px; overflow: hidden; box-shadow: 0 4px 24px rgba(0,0,0,0.07);">
                    <thead class="table-dark">
                        <tr>
                            <th scope="col" class="text-center">Mã đơn hàng</th>
                            <th scope="col" class="text-center">Ngày đặt hàng</th>
                            <th scope="col" class="text-center">Tổng tiền</th>
                            <th class="text-center">Phương thức thanh toán</th>
                            <th class="text-center">Thanh toán</th>
                            <th class="text-center">Trạng thái giao</th>
                            <th scope="col" class="text-center">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($orders as $order)
                            <tr>
                                <td class="text-center fw-bold">#{{ $order->id }}</td>
                                <td class="text-center">{{ $order->created_at->format('d/m/Y H:i') }}</td>
                                <td class="text-end text-primary fw-semibold">
                                    {{ number_format($order->total_amount, 0, ',', '.') }} <span
                                        class="text-muted">VND</span></td>
                                <td class="text-center">
                                    @if ($order->payment_method == 'cod')
                                        <span class="badge bg-secondary">Thanh toán khi nhận hàng</span>
                                    @else
                                        <span class="badge bg-info text-dark">Chuyển khoản</span>
                                    @endif
                                </td>
                                <td class="text-center">
                                    @if ($order->payment_status == 'paid')
                                        <span class="badge bg-success">Đã thanh toán</span>
                                    @elseif($order->payment_status == 'pending')
                                        <span class="badge bg-warning text-dark">Chờ thanh toán</span>
                                    @else
                                        <span class="badge bg-secondary">{{ ucfirst($order->payment_status) }}</span>
                                    @endif
                                </td>
                                <td class="text-center">
                                    @if ($order->status == 'delivered')
                                        <span class="badge bg-success">Đã giao</span>
                                    @elseif($order->status == 'shipping')
                                        <span class="badge bg-primary">Đang giao</span>
                                    @elseif($order->status == 'pending')
                                        <span class="badge bg-warning text-dark">Chờ xử lý</span>
                                    @elseif($order->status == 'cancelled')
                                        <span class="badge bg-danger">Đã hủy</span>
                                    @else
                                        <span class="badge bg-secondary">{{ ucfirst($order->status) }}</span>
                                    @endif
                                </td>
                                <td class="text-center">
                                    <a href="{{ route('main.orders.view', $order->id) }}"
                                        class="btn btn-outline-primary btn-sm d-inline-flex align-items-center gap-1">
                                        <i class="bi bi-eye"></i> Xem chi tiết
                                    </a>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        @endif
    </div>
    <!-- Thêm Bootstrap Icons nếu chưa có -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        .table thead th {
            vertical-align: middle;
        }

        .table tbody td {
            vertical-align: middle;
        }

        .container {
            max-width: 1100px;
        }

        .table-responsive {
            padding: 0;
        }

        @media (max-width: 768px) {
            .table-responsive {
                font-size: 0.95rem;
            }

            .table th,
            .table td {
                padding: 0.5rem;
            }

            .container {
                padding-left: 2px;
                padding-right: 2px;
            }
        }
    </style>
@endsection
