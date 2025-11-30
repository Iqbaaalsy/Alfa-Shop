<?php

defined('BASEPATH') OR exit('No direct script access allowed');

class Product_model extends MY_Model
{
    protected $perPage = 5;

    // Fungsi untuk mendapatkan nilai default produk
    public function getDefaultValues()
    {
        return [
            'id_category'   => '',
            'slug'          => '',
            'title'         => '',
            'description'   => '',
            'size'          => '',
            'color'         => '',
            'type'          => '',
            'price'         => '',
            'is_available'  => 1,
            'image'         => ''
        ];
    }

    // Fungsi untuk mendapatkan aturan validasi
    public function getValidationRules()
    {
        return [
            ['field' => 'id_category', 'label' => 'Kategori', 'rules' => 'required'],
            ['field' => 'slug', 'label' => 'Slug', 'rules' => 'trim|required|callback_unique_slug'],
            ['field' => 'title', 'label' => 'Nama Produk', 'rules' => 'trim|required'],
            ['field' => 'description', 'label' => 'Deskripsi', 'rules' => 'trim|required'],
            ['field' => 'size', 'label' => 'Ukuran', 'rules' => 'trim|required'],
            ['field' => 'color', 'label' => 'Warna', 'rules' => 'trim|required'],
            ['field' => 'type', 'label' => 'Tipe', 'rules' => 'required'],
            ['field' => 'price', 'label' => 'Harga', 'rules' => 'trim|required|numeric'],
            ['field' => 'is_available', 'label' => 'Ketersediaan', 'rules' => 'required']
        ];
    }

    // Fungsi untuk meng-upload gambar produk
    public function uploadImage($fieldName, $fileName) 
    {
        $config = [
            'upload_path'       => './images/product',
            'file_name'         => $fileName,
            'allowed_types'     => 'jpg|gif|png|jpeg|JPG|PNG',
            'max_size'          => 20480,
            'max_width'         => 0,
            'max_height'        => 0,
            'overwrite'         => true,
            'file_ext_tolower'  => true 
        ];

        $this->load->library('upload', $config);

        if ($this->upload->do_upload($fieldName)) {
            return $this->upload->data();
        } else {
            $this->session->set_flashdata('image_error', $this->upload->display_errors('', ''));
            return false;
        }
    }

    // Fungsi untuk menghapus gambar produk
    public function deleteImage($fileName)
    {
        $filePath = "./images/product/$fileName";
        if (file_exists($filePath)) {
            unlink($filePath);
        }
    }

    // Fungsi untuk mendapatkan saran produk berdasarkan keyword
    public function get_product_suggestions($keyword)
    {
        $this->db->like('title', $keyword);           // Menyaring berdasarkan title
        $this->db->or_like('description', $keyword);  // Menyaring berdasarkan description
        $this->db->where('is_available', 1);         // Pastikan produk tersedia
        $this->db->where('delete', 1);                // Pastikan produk tidak terhapus
        $this->db->limit(10);                         // Batasi jumlah hasil, misalnya hanya 10 produk

        $query = $this->db->get('product');

        return $query->result_array(); // Mengembalikan hasil sebagai array
    }
}

/* End of file Product_model.php */
