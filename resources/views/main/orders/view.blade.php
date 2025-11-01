@extends('main.master')

@section('content')
<div class="container" style="max-width: 900px; margin-bottom: 60px;">
    <h1 class="text-center mt-2 mb-4">Chi tiết đơn hàng</h1>
    @if (session('success'))
    <div class="alert alert-success">{{ session('success') }}</div>
    @endif
    @if (session('error'))
    <div class="alert alert-danger">{{ session('error') }}</div>
    @endif
    @php
        // Lấy giá trị thực tế, loại bỏ khoảng trắng
        $status = trim($order->status);
        $paymentStatus = trim($order->payment_status);
        // Nếu đã giao hoặc đã thanh toán thì không cho phép hủy
        if ($status === 'delivered' || $paymentStatus === 'paid') {
            $canCancel = false;
        } else {
            $canCancel = now()->diffInMinutes($order->created_at) < 10;
        }
    @endphp
    @if($canCancel)
        <div class="text-center mb-3">
            <form action="{{ route('main.orders.cancel', $order->id) }}" method="POST" id="cancel-order-form">
                @csrf
                <button type="submit" class="btn btn-danger rounded-pill px-4" id="cancel-order-btn">
                    <i class="bi bi-x-circle"></i> Hủy đơn hàng
                    <span id="cancel-timer" class="ms-2 small text-white-50"></span>
                </button>
            </form>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script>
            // Đếm ngược thời gian còn lại để hủy đơn (tính từ thời điểm tạo đơn, không reset khi reload)
            document.addEventListener('DOMContentLoaded', function() {
                // Lấy thời gian tạo đơn và thời gian hiện tại từ server (đảm bảo chính xác)
                var createdAt = new Date(@json($order->created_at->format('Y-m-d H:i:s')));
                var now = new Date(@json(now()->format('Y-m-d H:i:s')));
                var diff = Math.floor((now - createdAt) / 1000); // số giây đã trôi qua
                var timer = Math.max(0, 600 - diff); // 600 giây = 10 phút
                var btn = document.getElementById('cancel-order-btn');
                var timerSpan = document.getElementById('cancel-timer');
                function updateTimerDisplay(t) {
                    var min = Math.floor(t / 60);
                    var sec = t % 60;
                    timerSpan.textContent = '(Còn ' + min + ' phút ' + (sec < 10 ? '0' : '') + sec + ' giây)';
                }
                updateTimerDisplay(timer);
                var interval = setInterval(function() {
                    if (timer <= 0) {
                        btn.style.display = 'none';
                        timerSpan.textContent = '(Hết thời gian hủy đơn)';
                        clearInterval(interval);
                        // Reload lại trang sau 1s để cập nhật trạng thái (ẩn nút hủy)
                        setTimeout(function() { location.reload(); }, 1000);
                        return;
                    }
                    timer--;
                    updateTimerDisplay(timer);
                }, 1000);

                // Xác nhận khi bấm nút hủy đơn
                var form = document.getElementById('cancel-order-form');
                form.addEventListener('submit', function(e) {
                    e.preventDefault();
                    Swal.fire({
                        title: 'Bạn chắc chắn muốn hủy đơn hàng?',
                        text: 'Sau khi hủy, đơn hàng sẽ không thể khôi phục!',
                        icon: 'warning',
                        showCancelButton: true,
                        confirmButtonColor: '#d33',
                        cancelButtonColor: '#3085d6',
                        confirmButtonText: 'Hủy đơn hàng',
                        cancelButtonText: 'Không'
                    }).then((result) => {
                        if (result.isConfirmed) {
                            form.submit();
                        }
                    });
                });
            });
        </script>
    @endif
    @if (session('success'))
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                Swal.fire({
                    icon: 'success',
                    title: 'Thành công',
                    text: '{{ session('success') }}',
                    timer: 2000,
                    showConfirmButton: false,
                    position: 'top-end',
                    toast: true
                });
            });
        </script>
    @endif
    @if (session('error'))
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                Swal.fire({
                    icon: 'error',
                    title: 'Lỗi',
                    text: '{{ session('error') }}',
                    timer: 2000,
                    showConfirmButton: false,
                    position: 'top-end',
                    toast: true
                });
            });
        </script>
    @endif
    <div class="card shadow rounded-4 mb-4">
        <div class="card-header bg-danger text-white rounded-top-4">
            <h3 class="mb-0"><i class="bi bi-receipt"></i> Thông tin đơn hàng</h3>
        </div>
        <div class="card-body row">
            <div class="col-md-6 mb-3 mb-md-0">
                <h5 class="fw-bold mb-2">Người đặt hàng</h5>
                <p><i class="bi bi-person"></i> <strong>Họ tên:</strong> {{ $order->user->name }}</p>
                <p><i class="bi bi-telephone"></i> <strong>Số điện thoại:</strong> {{ $order->user->phone_number }}</p>
                <p><i class="bi bi-envelope"></i> <strong>Email:</strong> {{ $order->user->email }}</p>
                <p><i class="bi bi-geo-alt"></i> <strong>Địa chỉ:</strong> {{ $order->user->address }}</p>
            </div>
            <div class="col-md-6">
                <h5 class="fw-bold mb-2">Người nhận hàng</h5>
                <p><i class="bi bi-person-check"></i> <strong>Họ tên:</strong> {{ $order->receiver_name }}</p>
                <p><i class="bi bi-telephone"></i> <strong>Số điện thoại:</strong> {{ $order->receiver_phone }}</p>
                <p><i class="bi bi-geo-alt"></i> <strong>Địa chỉ nhận hàng:</strong> {{ $order->address }}</p>
            </div>
            <div class="col-12 mt-3">
                <div class="row g-2">
                    <div class="col-md-4 col-6"><strong>Mã đơn hàng:</strong> <span class="badge bg-danger">#{{ $order->id }}</span></div>
                    <div class="col-md-4 col-6"><strong>Tổng tiền:</strong> <span class="text-danger fw-bold">{{ number_format($order->total_amount, 0, ',', '.') }} VND</span></div>
                    <div class="col-md-4 col-6"><strong>Phương thức thanh toán:</strong> <span class="badge bg-dark">{{ $order->payment_method == 'cod' ? 'Thanh toán khi nhận hàng' : 'Chuyển khoản' }}</span></div>
                    <div class="col-md-4 col-6"><strong>Trạng thái:</strong> 
                        @if($order->status == 'delivered')
                            <span class="badge bg-danger">Đã giao</span>
                        @elseif($order->status == 'shipping')
                            <span class="badge bg-dark">Đang giao</span>
                        @elseif($order->status == 'pending')
                            <span class="badge bg-warning text-dark">Chờ xử lý</span>
                        @elseif($order->status == 'cancelled')
                            <span class="badge bg-secondary">Đã hủy</span>
                        @else
                            <span class="badge bg-secondary">{{ ucfirst($order->status) }}</span>
                        @endif
                    </div>
                    <div class="col-md-4 col-6"><strong>Thanh toán:</strong> 
                        @if($order->payment_status == 'paid')
                            <span class="badge bg-danger">Đã thanh toán</span>
                        @elseif($order->payment_status == 'pending')
                            <span class="badge bg-warning text-dark">Chờ thanh toán</span>
                        @else
                            <span class="badge bg-secondary">{{ ucfirst($order->payment_status) }}</span>
                        @endif
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="card shadow rounded-4 mb-4">
        <div class="card-header bg-danger text-white rounded-top-4">
            <h4 class="mb-0"><i class="bi bi-box-seam"></i> Sản phẩm trong đơn hàng</h4>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-bordered border-dark table-hover align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th class="text-center">Ảnh</th>
                            <th class="text-center">Tên sản phẩm</th>
                            <th class="text-center">Mã SP</th>
                            <th class="text-center">Giá</th>
                            <th class="text-center">Số lượng</th>
                            <th class="text-center">Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($order->items as $item)
                        <tr>
                            <td class="text-center">
                                @if(isset($item->product_image))
                                    <img src="{{ asset($item->product_image) }}" alt="{{ $item->product_name }}" style="width: 60px; height: 60px; object-fit: cover; border-radius: 0.5rem;">
                                @else
                                    <span class="text-muted">Không có ảnh</span>
                                @endif
                            </td>
                            <td class="text-center">{{ $item->product_name }}</td>
                            <td class="text-center"><span class="badge bg-danger">#{{ $item->product_id ?? '-' }}</span></td>
                            <td class="text-end">{{ number_format($item->price, 0, ',', '.') }} VND</td>
                            <td class="text-center">{{ $item->quantity }}</td>
                            <td class="text-end fw-bold">{{ number_format($item->price * $item->quantity, 0, ',', '.') }} VND</td>
                        </tr>
                        @endforeach
                    </tbody>
                    <tfoot>
                        <tr>
                            <td colspan="5" class="text-end fw-bold">Tổng cộng:</td>
                            <td class="text-end text-danger fw-bold">{{ number_format($order->total_amount, 0, ',', '.') }} VND</td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        </div>
    </div>
</div>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<style>
.card { border-radius: 1.5rem !important; }
.card-header { border-radius: 1.5rem 1.5rem 0 0 !important; }
.table th, .table td { vertical-align: middle !important; }
.table thead th { background: #f8f9fa; }
</style>
@endsection