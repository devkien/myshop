<div id="cart-toast" class="toast align-items-center text-white bg-success border-0 position-fixed bottom-0 end-0 m-4" role="alert" aria-live="assertive" aria-atomic="true" style="z-index: 9999; min-width: 300px; display: none;">
  <div class="d-flex">
    <div class="toast-body">
      <span id="cart-toast-message">Sản phẩm đã được thêm vào giỏ hàng!</span>
    </div>
    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
  </div>
</div>
<script>
    function showCartToast(message) {
        const toast = document.getElementById('cart-toast');
        document.getElementById('cart-toast-message').innerText = message;
        toast.style.display = 'block';
        setTimeout(() => {
            toast.style.display = 'none';
        }, 2500);
    }
</script>
