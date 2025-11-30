<?php

defined('BASEPATH') OR exit('No direct script access allowed');

class Shop extends MY_Controller 
{
    public function __construct()
    {
        parent::__construct();
        // Memuat model yang diperlukan
        $this->load->model('Product_model');
        $this->load->library('pagination');
    }

    // Fungsi untuk menangani auto-suggest
    public function autosuggest()
    {
        // Mendapatkan keyword dari request GET
        $keyword = $this->input->get('keyword');

        // Jika ada keyword, cari produk yang sesuai
        if (!empty($keyword)) {
            // Mendapatkan saran produk dari model
            $suggestions = $this->Product_model->get_product_suggestions($keyword);

            // Format hasil sebagai array yang akan dikirimkan dalam JSON
            $formatted_suggestions = array_map(function($item) {
                return [
                    'product_title' => $item['title'],   // Nama produk
                    'product_slug'  => $item['slug'],    // Slug produk untuk URL
                ];
            }, $suggestions);

            // Mengembalikan hasil dalam format JSON
            echo json_encode($formatted_suggestions);
        } else {
            // Jika tidak ada keyword, mengembalikan array kosong
            echo json_encode([]);
        }
    }

    // Fungsi lainnya (seperti kesehatan, olahraga, kategori, dsb.) tetap ada

    public function kesehatan($page = null)
    {
        $data['title']      = 'Produk Kesehatan';
        $data['content']    = $this->shop->paginate($page)->where('type', 'K')->where('delete', 1)->get();
        $data['total_rows'] = $this->shop->where('type', 'K')->where('delete', 1)->count();
        $data['pagination'] = $this->shop->makePagination(
            base_url('shop/kesehatan'), 3, $data['total_rows']
        );
        $data['page']       = 'pages/users/kesehatan';

        $this->view($data);
    }

    public function olahraga($page = null)
    {
        $data['title']      = 'Produk Olahraga';
        $data['content']    = $this->shop->paginate($page)->where('type', 'O')->where('delete', 1)->get();
        $data['total_rows'] = $this->shop->where('type', 'O')->where('delete', 1)->count();
        $data['pagination'] = $this->shop->makePagination(
            base_url('shop/olahraga'), 3, $data['total_rows']
        );
        $data['page']       = 'pages/users/olahraga';

        $this->view($data);
    }

    public function category($category, $page = null)
    {
        $data['title']      = 'Belanja';
        $data['content']    = $this->shop->select(
                [
                    'product.id', 'product.title AS product_title', 
                    'product.image', 'product.price', 'product.slug As product_slug', 'category.title AS category_title', 'category.slug AS category_slug'
                ]
            )
            ->join('category')
            ->where('product.is_available', 1)
            ->where('delete', 1)
            ->where('category.slug', $category)
            ->paginate($page)
            ->get();

        $data['total_rows'] = $this->shop->where('product.is_available', 1)->where('category.slug', $category)->join('category')->count();
        $data['pagination'] = $this->shop->makePagination(
            base_url("shop/category/$category"), 4, $data['total_rows']
        );
        $data['category']   = ucwords(str_replace('-', ' ', $category));
        $data['page']       = 'pages/users/shop';
        
        $this->view($data);
    }

    public function search($page = null)
    {
        $keyword = $this->input->get('keyword', true);
        
        if (!$keyword) {
            redirect(base_url('/'));
        }

        $data['title']      = 'Pencarian: Produk';
        $data['content']    = $this->shop->select(
                [
                    'product.id', 'product.title AS product_title', 
                    'product.image', 'product.price', 'product.slug As product_slug', 'category.title AS category_title', 'category.slug AS category_slug'
                ]
            )
            ->join('category')
            ->like('product.title', $keyword)
            ->orLike('product.description', $keyword)
            ->paginate($page)
            ->get();

        $data['total_rows'] = $this->shop->like('product.title', $keyword)->orLike('product.description', $keyword)->count();
        $data['pagination'] = $this->shop->makePagination(
            base_url('shop/search'), 3, $data['total_rows']
        );
        $data['page']       = 'pages/users/shop';

        $this->view($data);
    }

    public function detail($slug)
    {
        $data['title'] = 'Detail Produk';
        $data['content'] = $this->shop->select(
            ['product.id', 'product.title AS product_title', 'product.description', 'product.size', 'product.color', 'product.price', 'product.is_available', 'product.image', 'category.title AS category_title']
        )
        ->join('category')
        ->where('product.slug', $slug)
        ->first(); // Mengambil data produk pertama

        if (!$data['content']) {
            // Jika produk tidak ditemukan, kirimkan response 404 atau pesan error
            show_404();  // Bisa menggunakan redirect ke halaman lain jika produk tidak ditemukan
        }

        $data['page'] = 'pages/users/detail';
        $this->view($data);
    }
}

/* End of file Shop.php */
