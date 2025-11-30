<?php

defined('BASEPATH') OR exit('No direct script access allowed');

class Login_model extends MY_Model 
{
    protected $table = 'user'; // Nama tabel pengguna

    public function getDefaultValues()
    {
        return [
            'email'     => '',
            'password'  => ''
        ];
    }

    public function getValidationRules()
    {
        $validationRules = [
            [
                'field' =>  'email',
                'label' =>  'E-mail',
                'rules' =>  'trim|required|valid_email'
            ],
            [
                'field' =>  'password',
                'label' =>  'Password',
                'rules' =>  'required'
            ]
        ];

        return $validationRules;
    }

    public function run($input)
    {
        // Mencari pengguna berdasarkan email dan memastikan akun aktif
        $query = $this->where('email', strtolower($input->email))
                    ->where('is_active', 1)
                    ->first();
        
        if (!empty($query) && hashEncryptVerify($input->password, $query->password)) {
            // Menyimpan sesi pengguna jika login berhasil
            $sess_data = [
                'id'        => $query->id,
                'name'      => $query->name,
                'email'     => $query->email,
                'is_login'  => true
            ];
            // Set session data
            $this->session->set_userdata($sess_data);
            return true;
        }

        return false;
    }

    // Fungsi untuk mengambil data pengguna berdasarkan email
    public function getUserData($email)
    {
        return $this->where('email', strtolower($email))->first(); // Ambil data pengguna berdasarkan email
    }
}

/* End of file Login_model.php */
