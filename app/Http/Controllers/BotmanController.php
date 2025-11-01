<?php

namespace App\Http\Controllers;

use BotMan\BotMan\BotMan;
use Illuminate\Http\Request;
use BotMan\BotMan\Messages\Incoming\Answer;
use App\Models\Product;
use App\Models\Footer;

class BotManController extends Controller
{

    public function handle()
    {
        $botman = app('botman');


        $botman->hears('{message}', function ($botman, $message) {
            $message = strtolower($botman->getMessage()->getText());
            if (strpos($message, 'chào') !== false || strpos($message, 'hello') !== false || strpos($message, 'hi') !== false) {
                $botman->reply("Xin chào! Tôi là trợ lý ảo của MYKINGDOM. Bạn cần hỗ trợ gì về sản phẩm, đơn hàng hoặc dịch vụ?");
            } else if (strpos($message, 'giờ làm việc') !== false || strpos($message, 'giờ mở cửa') !== false || strpos($message, 'làm việc') !== false) {
                $botman->reply("MYKINGDOM phục vụ tất cả các ngày trong tuần từ 8:30 đến 17:30. Nếu bạn cần hỗ trợ ngoài giờ, hãy để lại tin nhắn!");
            } else if (strpos($message, 'địa chỉ') !== false || strpos($message, 'cửa hàng') !== false || strpos($message, 'showroom') !== false) {
                $botman->reply("Địa chỉ tổng kho: Nhuệ Giang, Tây Mỗ, Nam Từ Liêm, Hà Nội, Việt Nam. Bạn muốn tìm cửa hàng gần nhất? Hãy để lại khu vực bạn quan tâm!");
            } else if (strpos($message, 'hotline') !== false || strpos($message, 'số điện thoại') !== false || strpos($message, 'liên hệ') !== false) {
                $hotline = Footer::all()->first();
                $botman->reply("Bạn có thể liên hệ với chúng tôi qua các số hotline sau:");
                $botman->reply($hotline->hotline1);
                $botman->reply($hotline->hotline2);
                $botman->reply($hotline->hotline3);
            } else if (strpos($message, 'facebook') !== false || strpos($message, 'fanpage') !== false) {
                $fb = Footer::all()->first();
                $botman->reply("Fanpage Facebook chính thức của MYKINGDOM:");
                $botman->reply($fb->link_facebook);
            } else if (strpos($message, 'instagram') !== false || strpos($message, 'ig') !== false) {
                $fb = Footer::all()->first();
                $botman->reply("Instagram của MYKINGDOM:");
                $botman->reply($fb->link_instagram);
            } else if (strpos($message, 'tiktok') !== false) {
                $fb = Footer::all()->first();
                $botman->reply("TikTok của MYKINGDOM:");
                $botman->reply($fb->link_tiktok);
            } else if (strpos($message, 'email') !== false) {
                $email = Footer::all()->first();
                $botman->reply("Email liên hệ: " . $email->email);
            } else if (strpos($message, 'phương thức thanh toán') !== false || strpos($message, 'thanh toán') !== false) {
                $botman->reply("Chúng tôi hỗ trợ thanh toán qua chuyển khoản ngân hàng, thẻ tín dụng, và thanh toán khi nhận hàng (COD). Bạn muốn biết thêm chi tiết về phương thức nào?");
            } else if (strpos($message, 'giao hàng') !== false || strpos($message, 'ship') !== false) {
                $botman->reply("MYKINGDOM giao hàng toàn quốc. Thời gian giao hàng từ 2–5 ngày tuỳ khu vực. Đơn hàng trên 500.000đ được miễn phí vận chuyển!");
            } else if (strpos($message, 'phí vận chuyển') !== false || strpos($message, 'phí ship') !== false) {
                $botman->reply("Phí vận chuyển từ 20.000đ - 35.000đ. Đơn hàng từ 500.000đ trở lên sẽ được miễn phí ship!");
            } else if (strpos($message, 'đổi trả') !== false || strpos($message, 'chính sách đổi trả') !== false) {
                $botman->reply("Bạn có thể đổi trả sản phẩm trong vòng 7 ngày nếu sản phẩm bị lỗi hoặc không đúng mô tả. Vui lòng giữ hóa đơn và liên hệ hotline để được hỗ trợ nhanh nhất.");
            } else if (strpos($message, 'giám đốc') !== false || strpos($message, 'sếp') !== false) {
                $botman->reply("Giám đốc của MYKINGDOM là: Đàm Trung Kiên.");
            } else if (strpos($message, 'ưu đãi') !== false || strpos($message, 'khuyến mãi') !== false || strpos($message, 'deal') !== false) {
                $products = Product::where('name', 'like', '%ưu đãi%')
                    ->orWhere('name', 'like', '%khuyến mãi%')
                    ->orWhere('name', 'like', '%deal%')
                    ->orderBy('updated_at', 'desc')->limit(3)->get();
                if ($products->isNotEmpty()) {
                    $botman->reply("Các sản phẩm ưu đãi nổi bật:");
                    foreach ($products as $index => $product) {
                        $botman->reply(($index+1) . ". " . $product->name);
                    }
                    $botman->reply("Bạn muốn xem thêm sản phẩm nào? Hãy nhập tên sản phẩm hoặc danh mục!");
                } else {
                    $botman->reply("Hiện chưa có ưu đãi nổi bật. Hãy theo dõi fanpage để cập nhật khuyến mãi mới nhất!");
                }
            } else if (strpos($message, 'sản phẩm mới') !== false || strpos($message, 'hàng mới') !== false || strpos($message, 'hot') !== false) {
                $products = Product::orderBy('created_at', 'desc')->limit(3)->get();
                if ($products->isNotEmpty()) {
                    $botman->reply("Sản phẩm mới nhất tại MYKINGDOM:");
                    foreach ($products as $index => $product) {
                        $botman->reply(($index+1) . ". " . $product->name);
                    }
                } else {
                    $botman->reply("Chúng tôi đang cập nhật thêm sản phẩm mới. Bạn vui lòng quay lại sau hoặc liên hệ hotline để được tư vấn!");
                }
            } else if (strpos($message, 'đồ chơi') !== false || strpos($message, 'xe đạp') !== false) {
                $products = Product::where('name', 'like', '%đồ chơi%')
                    ->orWhere('name', 'like', '%xe đạp%')
                    ->orderBy('updated_at', 'desc')->limit(3)->get();
                if ($products->isNotEmpty()) {
                    $botman->reply("Một số sản phẩm bạn có thể quan tâm:");
                    foreach ($products as $index => $product) {
                        $botman->reply(($index+1) . ". " . $product->name);
                    }
                } else {
                    $botman->reply("Hiện chúng tôi đang cập nhật thêm sản phẩm. Bạn liên hệ hotline để được tư vấn nhé!");
                }
            } else if (strpos($message, 'web') !== false || strpos($message, 'website') !== false) {
                $botman->reply("Bạn muốn làm web, liên hệ email: damtrungkien229@gmail.com để được tư vấn giải pháp website bán hàng chuyên nghiệp!");
            } else {
                $botman->reply("Xin lỗi, tôi chưa hiểu ý bạn. Bạn có thể hỏi về sản phẩm, đơn hàng, chính sách hoặc liên hệ trực tiếp hotline để được hỗ trợ nhanh nhất!");
            }
        });



        $botman->listen();
    }
}
