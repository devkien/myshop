$(document).ready(function () {
    // Sử dụng class để xử lý sự kiện submit của tất cả các form có class là 'add-to-cart-form'
    $(document).on("submit", ".add-to-cart-form", function (e) {
        e.preventDefault();

        var formData = $(this).serialize(); // Serialize form data của form hiện tại

        $.ajax({
            url: "/cart/add", // Đặt URL cụ thể tại đây
            method: "POST", // Đặt method POST
            data: formData, // Dữ liệu gửi đi là formData đã được serialize

            success: function (response) {
                // alert(response); // Bỏ alert, dùng toast
                if (typeof showCartToast === 'function') {
                    showCartToast('Đã thêm sản phẩm vào giỏ hàng!');
                }
                // Cập nhật số lượng giỏ hàng trên header nếu có cart_count
                if (response.cart_count !== undefined && typeof window.updateCartCount === 'function') {
                    window.updateCartCount(response.cart_count);
                }
            },
            error: function (xhr, status, error) {
                var err = JSON.parse(xhr.responseText); // Parse JSON response từ server
                if (err.error) {
                    if (typeof showCartToast === 'function') {
                        showCartToast(err.error);
                    } else {
                        alert(err.error);
                    }
                } else {
                    if (typeof showCartToast === 'function') {
                        showCartToast('Có lỗi xảy ra. Vui lòng thử lại sau!');
                    } else {
                        alert('Có lỗi xảy ra. Vui lòng thử lại sau!');
                    }
                }
            },
        });
    });
});
