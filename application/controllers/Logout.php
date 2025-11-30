<?php

defined('BASEPATH') OR exit('No direct script access allowed');

class Logout extends CI_Controller {

    public function index()
    {
        // Hapus data sesi yang relevan
        $this->session->unset_userdata(['id', 'name', 'email', 'is_login']);
        
        // Hancurkan sesi
        $this->session->sess_destroy();

        // Redirect pengguna ke halaman utama
        redirect(base_url());
    }
}

/* End of file Logout.php */
