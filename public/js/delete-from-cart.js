$(document).ready(function () {
    $(document).on("submit", "form[id^='form-remove-']", function (e) {
        e.preventDefault(); // Ngăn chặn hành vi submit mặc định của form

        var form = $(this);
        var formData = form.serialize();
        var actionUrl = form.attr("action");

        $.ajax({
            url: actionUrl,
            method: "POST",
            data: formData,
            success: function (response) {
                // Hiển thị thông báo chuyên nghiệp bằng SweetAlert2
                Swal.fire({
                    icon: 'success',
                    title: 'Đã xóa sản phẩm!',
                    text: response.message || 'Sản phẩm đã được xóa khỏi giỏ hàng.',
                    timer: 1500,
                    showConfirmButton: false,
                    position: 'top-end',
                    toast: true
                });
                // Cập nhật số lượng giỏ hàng trên header nếu có cart_count
                if (response.cart_count !== undefined && typeof window.updateCartCount === 'function') {
                    window.updateCartCount(response.cart_count);
                }
                // Xóa dòng sản phẩm khỏi bảng
                form.closest('tr').remove();
                // Nếu không còn sản phẩm nào, reload để hiển thị trạng thái trống
                if ($('form[id^="form-remove-"]').length === 0) {
                    setTimeout(function(){ location.reload(); }, 1000);
                }
            },
            error: function (xhr) {
                var err = xhr.responseJSON || {};
                Swal.fire({
                    icon: 'error',
                    title: 'Lỗi',
                    text: err.error || 'Có lỗi xảy ra. Vui lòng thử lại sau!',
                    timer: 2000,
                    showConfirmButton: false,
                    position: 'top-end',
                    toast: true
                });
            },
        });
    });
});
