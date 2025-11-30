<?php

defined('BASEPATH') OR exit('No direct script access allowed');

class Login extends MY_Controller {

    public function __construct()
    {
        parent::__construct();
        // Cek apakah pengguna sudah login
        $is_login = $this->session->userdata('is_login');

        // Jika sudah login, redirect ke halaman utama
        if ($is_login) {
            redirect(base_url(), 'refresh');
            return;
        }
    }
    
    public function index()
    {
        // Menangani input form login
        if (!$this->input->post()) {
            $input = (object) $this->login->getDefaultValues(); // Ambil nilai default
        } else {
            $input = (object) $this->input->post(null, true); // Ambil input dari form
        }

        // Validasi form login
        if (!$this->login->validate()) {
            $data['title']  = "Login";
            $data['input']  = $input;
            $data['page']   = 'pages/auth/login'; // Page yang akan dimuat

            $this->view($data); // Menampilkan form login
            return;
        }

        // Jika validasi sukses, coba jalankan login
        if ($this->login->run($input)) {
            // Jika login berhasil, set sesi untuk pengguna
            $user_data = $this->login->getUserData($input->email); // Ambil data pengguna berdasarkan email
            $this->session->set_userdata('is_login', true);  // Menyimpan status login
            $this->session->set_userdata('user_id', $user_data->id);  // Menyimpan ID pengguna
            $this->session->set_userdata('user_email', $user_data->email);  // Menyimpan email pengguna

            // Redirect ke halaman utama setelah login berhasil
            redirect(base_url());
        } else {
            // Jika login gagal, set flashdata error dan redirect kembali ke halaman login
            $this->session->set_flashdata('error', 'Oops! Email atau Password Salah.');
            redirect(base_url('login'));
        }
    }
}

/* End of file Login.php */
