<!-- Navbar HTML -->
<nav class="navbar sticky-top navbar-expand-lg navbar-black" style="border: 1px solid #ccc;">
    <div class="container">
        <a class="navbar-brand" href="<?= base_url() ?>" style="color: #008ecc;">ALFA SHOP</a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav mx-auto">
                <li class="nav-item">
                    <form action="<?= base_url('shop/search') ?>" method="POST" class="form-inline">
                        <div class="input-group input-navbar">
                            <input type="text" name="keyword" class="form-control" id="searchInput" size="40" placeholder="Cari Produk" autocomplete="off">
                            <div class="input-group-append button-navbar">
                                <button class="btn btn-light" type="submit"><i class="fas fa-search"></i></button>
                            </div>
                        </div>
                    </form>
                    <!-- Daftar Saran -->
                    <ul id="suggestions" class="list-group" style="position: absolute; z-index: 1000; width: 100%; background-color: white; border: 1px solid #ccc; display: none;"></ul>
                </li>
            </ul>
            <ul class="navbar-nav">
                <?php $currentPage = $this->uri->segment(1); ?>
                <!-- Cek apakah pengguna sudah login -->
                <?php if (!$this->session->userdata('is_login')): ?>
                    <li class="nav-item">
                        <a href="<?= base_url('login') ?>" class="nav-link text-white" style="color: #008ecc;">Login</a>
                    </li>
                    <li class="nav-item">
                        <a href="<?= base_url('register') ?>" class="nav-link text-white" style="color: #008ecc;">Register</a>
                    </li>
                <?php else: ?>
                    <!-- Tombol Orders -->
                    <li class="nav-item <?= $currentPage === 'myorder' ? 'active' : '' ?>">
                        <a href="<?= base_url('myorder') ?>" class="nav-link text-white" style="color: #008ecc;">
                            <i class="fas fa-box"></i> Orders
                        </a>
                    </li>
                    <!-- Tombol Keranjang -->
                    <li class="nav-item">
                        <a href="<?= base_url('cart') ?>" class="nav-link text-white" style="color: #008ecc;">
                            <i class="fas fa-shopping-cart"></i> 
                            <span>(<?= getCart() ?> Produk)</span>
                        </a>
                    </li>
                    <!-- Tombol Logout -->
                    <li class="nav-item">
                        <a href="<?= base_url('logout') ?>" class="nav-link text-white" style="color: #008ecc;">Logout</a>
                    </li>
                <?php endif; ?>
            </ul>
        </div>
    </div>
</nav>

<!-- Gaya CSS untuk Tombol Aktif -->
<style>
.nav-item.active .nav-link {
    font-weight: bold;
    text-decoration: underline;
    color: #0056b3 !important;
}
</style>

<!-- Sertakan jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
$(document).ready(function() {
    $('#searchInput').on('input', function() {
        var keyword = $(this).val();
        if (keyword.length > 1) {
            $.ajax({
                url: '<?= base_url('shop/autosuggest') ?>',
                type: 'GET',
                data: { keyword: keyword },
                success: function(response) {
                    try {
                        var suggestions = JSON.parse(response);
                        $('#suggestions').empty().show();
                        if (suggestions.length > 0) {
                            suggestions.forEach(function(suggestion) {
                                $('#suggestions').append('<li class="list-group-item"><a href="<?= base_url("shop/detail/") ?>' + suggestion.product_slug + '">' + suggestion.product_title + '</a></li>');
                            });
                        } else {
                            $('#suggestions').append('<li class="list-group-item">Tidak ada produk ditemukan</li>');
                        }
                    } catch (e) {
                        console.error('Error parsing JSON:', e);
                        $('#suggestions').empty().append('<li class="list-group-item">Error menampilkan saran.</li>');
                    }
                },
                error: function(xhr, status, error) {
                    console.error('AJAX request failed:', status, error);
                    $('#suggestions').empty().append('<li class="list-group-item">Terjadi kesalahan saat mencari produk.</li>');
                }
            });
        } else {
            $('#suggestions').hide();
        }
    });

    $(document).on('click', '#suggestions li', function() {
        $('#searchInput').val($(this).text());
        $('#suggestions').hide();
    });

    $(document).click(function(event) {
        if (!$(event.target).closest('#searchInput').length) {
            $('#suggestions').hide();
        }
    });
});
</script>
