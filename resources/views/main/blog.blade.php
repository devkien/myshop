@extends('main.master')
@section('content')
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-8 col-md-10">
            <div class="card shadow border-0">
                <div class="card-body p-5">
                    <h1 class="text-center text-danger mb-4">Blog MYKINGDOM - Thế Giới Đồ Chơi Sáng Tạo</h1>
                    <img src="{{ asset('img/blog-banner.jpg') }}" class="img-fluid rounded mb-4 w-100" alt="Blog MYKINGDOM">
                    <p class="lead text-center mb-4">
                        Chào mừng bạn đến với Blog chính thức của MYKINGDOM! Nơi chia sẻ kiến thức, cảm hứng, kinh nghiệm nuôi dạy trẻ, cập nhật xu hướng đồ chơi giáo dục, review sản phẩm mới và các chương trình ưu đãi hấp dẫn dành cho gia đình Việt.
                    </p>
                    <hr>
                    <h3 class="text-danger">Sứ mệnh của chúng tôi</h3>
                    <p>
                        MYKINGDOM không chỉ là hệ thống bán lẻ đồ chơi trẻ em hàng đầu Việt Nam mà còn là người bạn đồng hành cùng các bậc phụ huynh trên hành trình nuôi dưỡng trí tuệ, cảm xúc và kỹ năng cho trẻ nhỏ. Blog này ra đời với mong muốn:
                    </p>
                    <ul>
                        <li>Chia sẻ kiến thức nuôi dạy con khoa học, hiện đại.</li>
                        <li>Giới thiệu các sản phẩm đồ chơi an toàn, sáng tạo, phù hợp từng độ tuổi.</li>
                        <li>Cập nhật xu hướng giáo dục, phương pháp học tập mới trên thế giới.</li>
                        <li>Lan tỏa cảm hứng chơi cùng con, gắn kết gia đình.</li>
                        <li>Thông tin các chương trình ưu đãi, sự kiện hấp dẫn tại MYKINGDOM.</li>
                    </ul>
                    <h3 class="text-danger mt-4">Nội dung nổi bật</h3>
                    <ul>
                        <li><b>Review sản phẩm:</b> Đánh giá chi tiết các dòng đồ chơi nổi bật, hướng dẫn chọn mua phù hợp.</li>
                        <li><b>Góc cha mẹ:</b> Chia sẻ kinh nghiệm thực tế, bí quyết nuôi dạy con thông minh, hạnh phúc.</li>
                        <li><b>Xu hướng giáo dục:</b> Phân tích các phương pháp giáo dục sớm, STEAM, Montessori, Reggio Emilia...</li>
                        <li><b>Hoạt động & sự kiện:</b> Cập nhật các chương trình khuyến mãi, workshop, minigame hấp dẫn.</li>
                    </ul>
                    <div class="text-center mt-4">
                        <a href="{{ route('main.home') }}" class="btn btn-danger px-4 py-2">Khám phá sản phẩm MYKINGDOM</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
