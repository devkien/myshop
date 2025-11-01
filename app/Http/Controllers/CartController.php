<?php

namespace App\Http\Controllers;

use App\Models\Cart;
use App\Models\CartItem;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Product;
use Illuminate\Support\Facades\Auth;
use Illuminate\Http\Request;
use Carbon\Carbon;
use Illuminate\Support\Facades\DB;

class CartController extends Controller
{
    //
    protected $guard;

    public function __construct()
    {
        $this->guard = 'web'; // 'web' cho users
    }

    public function addToCart(Request $request)
    {
        $user = Auth::guard($this->guard)->user();

        $cart = Cart::firstOrCreate(['user_id' => $user->id]);
        // Lấy thông tin sản phẩm
        $product = Product::find($request->product_id);
        // Kiểm tra nếu tổng quantity vượt quá product->quantity
        $totalQuantity = $cart->items()->where('product_id', $request->product_id)->sum('quantity');
        if ($totalQuantity + $request->quantity > $product->quantity) {
            // Trả về thông báo lỗi nếu tổng quantity vượt quá product->quantity
            return response()->json(['error' => 'Số lượng trong giỏ hàng vượt quá số lượng hiện có của sản phẩm'], 400);
        }
        $cartItem = $cart->items()->updateOrCreate(
            ['product_id' => $request->product_id],
            ['quantity' => DB::raw('quantity + ' . $request->quantity)]
        );

        // Tính lại tổng số lượng sản phẩm trong giỏ hàng
        $cart_count = $cart->items()->sum('quantity');
        // Lưu vào session để đồng bộ với header nếu cần
        session(['cart_count' => $cart_count]);

        // Trả về JSON gồm thông báo và số lượng mới
        return response()->json([
            'message' => 'Thêm vào giỏ thành công!',
            'cart_count' => $cart_count
        ]);
    }

    public function viewCart()
    {
        $user = Auth::guard($this->guard)->user();

        $cart = Cart::where('user_id', $user->id)->with('items.product')->first();
        return view('main.cart.view', compact('cart'));
    }
    public function removeCartItem(CartItem $cart_item)
    {
        // Kiểm tra xem cart_item có thuộc về user hiện tại không
        if ($cart_item->cart->user_id !== Auth::id()) {
            return response()->json(['error' => 'Bạn không có quyền thực hiện thao tác này.'], 403);
        }

        $cart = $cart_item->cart;
        $cart_item->delete();

        // Tính lại tổng số lượng sản phẩm còn lại trong giỏ hàng
        $cart_count = $cart->items()->sum('quantity');
        session(['cart_count' => $cart_count]);

        // Nếu là AJAX request thì trả về JSON
        if (request()->ajax()) {
            return response()->json([
                'message' => 'Đã xóa sản phẩm khỏi giỏ hàng!',
                'cart_count' => $cart_count
            ]);
        }

        return redirect()->route('main.cart.view');
    }

    public function showCheckoutForm()
    {
        $user = Auth::guard($this->guard)->user();
        $cart = Cart::where('user_id', $user->id)->with('items.product')->first();

        if (!$cart || $cart->items->isEmpty()) {
            return redirect()->route('main.cart.view');
        }

        return view('main.cart.checkoutform', compact('cart'));
    }






    //Orders

    //Main
    public function viewOrder(Order $order)
    {
        return view('main.orders.view', compact('order'));
    }



    public function allOrders()
    {
        $user = Auth::user();
        $orders = Order::where('user_id', $user->id)->orderBy('created_at', 'desc')->with('items.product')->get();

        return view('main.orders.all-orders', compact('orders'));
    }
    public function checkout(Request $request)
    {
        $user = Auth::guard($this->guard)->user();
        $cart = Cart::where('user_id', $user->id)->with('items.product')->first();

        if (!$cart || $cart->items->isEmpty()) {
            return redirect()->route('cart.view')->with('error', 'Giỏ hàng của bạn đang trống.');
        }

        $order = new Order();
        $order->user_id = $user->id;
        $order->total_amount = $cart->items->sum(function ($item) {
            return $item->product->price * $item->quantity;
        });
        $order->revenue = $order->total_amount - $cart->items->sum(function ($item) {
            return $item->product->import_price * $item->quantity;
        });
        $order->payment_method = $request->payment_method;
        // Sửa lại để lấy đúng thông tin người nhận hàng từ form
        $order->address = $request->receiver_address;
        $order->receiver_name = $request->receiver_name;
        $order->receiver_phone = $request->receiver_phone;
        $order->save();
        foreach ($cart->items as $item) {
            $orderItem = new OrderItem();
            $orderItem->order_id = $order->id;
            $orderItem->product_name = $item->product->name;
            $product = $item->product;
            $product->quantity = $product->quantity - $item->quantity;
            $orderItem->quantity = $item->quantity;
            $orderItem->price = $item->product->price;
            $product->save();
            $orderItem->save();
        }

        $cart->items()->delete();
        $cart->delete();
        // Đặt lại số lượng giỏ hàng về 0
        session(['cart_count' => 0]);

        if ($request->payment_method == 'bank_transfer') {
            // Lấy tổng số tiền cần thanh toán
            $total_amount = $order->total_amount;

            // Điều hướng đến trang thanh toán, ví dụ như trang VNPAY
            return view('main.cart.redirect_to_payment', [
                'total_amount' => $total_amount,
                'request_data' => $request->all(),
                'order' => $order, // Có thể cần truyền thêm dữ liệu khác nếu cần thiết
            ]);
        }

        return redirect()->route('main.orders.all-orders')->with('success', 'Đã tạo đơn hàng thành công.');
    }

    //Admin
    public function index(Request $request)
    {

        $query = Order::query();
        $totalRevenue = 0;
        if ($request->has('month') && !empty($request->month)) {
            $month = Carbon::parse($request->month);
            $query->whereYear('created_at', $month->year)
                ->whereMonth('created_at', $month->month);
            $totalRevenue = $query->sum('revenue');
        } else {
            // Sử dụng tháng hiện tại
            $month = Carbon::now();
            $totalRevenue = $query->whereYear('created_at', $month->year)
                ->whereMonth('created_at', $month->month)
                ->sum('revenue');
        }
        $orders = $query->orderBy('updated_at', 'desc')->paginate(6);
        // Thêm điều kiện để chỉ lấy các đơn hàng đã thanh toán
        $totalRevenue = $query->where('payment_status', 'Đã thanh toán')->sum('revenue');


        return view('admin.orders.index', ['orders' => $orders, 'month' => $month, 'totalRevenue' => $totalRevenue]);
    }
    public function show(Order $order)
    {
        $order->load('items.product'); // Load thông tin chi tiết sản phẩm trong đơn hàng
        return view('admin.orders.show', compact('order'));
    }
    public function markAsDelivered($orderId)
    {
        $order = Order::findOrFail($orderId);

        // Cập nhật trạng thái của đơn hàng thành "Đã giao"
        $order->status = 'Đã giao';
        $order->save();

        return redirect()->route('admin.orders.show', compact('order'))->with('success', 'Đã cập nhật trạng thái đơn hàng thành đã giao.');
    }

    public function markAsUnDelivered($orderId)
    {
        $order = Order::findOrFail($orderId);

        // Cập nhật trạng thái của đơn hàng thành "Đã giao"
        $order->status = 'Chưa giao';
        $order->save();

        return redirect()->route('admin.orders.show', compact('order'))->with('success', 'Đã cập nhật trạng thái đơn hàng thành chưa giao.');
    }



    public function markAsPayNotDone($orderId)
    {
        $order = Order::findOrFail($orderId);


        $order->payment_status = 'Chưa thanh toán';
        $order->save();

        return redirect()->route('admin.orders.show', compact('order'))->with('success', 'Đã cập nhật trạng thái đơn hàng thành chưa thanh toán.');
    }


    public function markAsPayDone($orderId)
    {
        $order = Order::findOrFail($orderId);


        $order->payment_status = 'Đã thanh toán';
        $order->save();

        return redirect()->route('admin.orders.show', compact('order'))->with('success', 'Đã cập nhật trạng thái đơn hàng thành đã thanh toán.');
    }
    public function deleteOrder(Order $order)
    {
        return view('admin.orders.delete', compact('order'));
    }
    public function destroyOrder(Order $order)
    {
        //
        $order->delete();

        return redirect()->route('admin.orders.index')->with('success', 'Hủy đơn thành công!');
    }
    public function cancelOrder(Order $order)
    {
        $user = Auth::guard($this->guard)->user();
        // Chỉ cho phép hủy đơn của chính mình, trạng thái pending, chưa quá 10 phút
        if ($order->user_id !== $user->id) {
            return redirect()->back()->with('error', 'Bạn không có quyền hủy đơn này!');
        }
        if ($order->status !== 'pending') {
            return redirect()->back()->with('error', 'Đơn hàng không thể hủy!');
        }
        if (now()->diffInMinutes($order->created_at) > 10) {
            return redirect()->back()->with('error', 'Đã quá thời gian cho phép hủy đơn!');
        }
        $order->status = 'cancelled';
        $order->save();
        return redirect()->route('main.orders.view', $order->id)->with('success', 'Đã hủy đơn hàng thành công!');
    }
}
