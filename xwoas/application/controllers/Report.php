<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Report extends CI_Controller {

    public function __construct()
	{
		parent::__construct();
		if (!$this->ion_auth->logged_in()) {
			redirect('auth');
        }
		$this->load->library(['datatables', 'form_validation']); // Load Library Ignited-Datatables
		$this->load->model('Master_model', 'master');
        $this->load->model('Report_model', 'report');
		$this->form_validation->set_error_delimiters('', '');
	}

	public function output_json($data, $encode = true)
	{
		if ($encode) $data = json_encode($data);
		$this->output->set_content_type('application/json')->set_output($data);
	}

    public function akses_admin()
    {
        if ( !$this->ion_auth->is_admin() ){
			show_error('Only admins can access this page , <a href="'.base_url('dashboard').'">Back to main menu</a>', 403, 'Access Prohibited');
		}
    }

    public function akses_karyawan()
    {
        if ( !$this->ion_auth->in_group('Karyawan') ){
			show_error('This page is specifically for employees, <a href="'.base_url('dashboard').'">Back to main menu</a>', 403, 'Forbidden Access');
		}
    }

    public function OnJobTraining($id)
	{
		$this->output_json($this->job->GetJobById($id, true), false);
	}

	/**
	 * BAGIAN ADMIN GANTENG
	 */


	public function index()
    {
        $user = $this->ion_auth->user()->row();
		$data = [
			'user' => $user,
            'judul' => 'Report',
            'subjudul' => 'Data Report'
        ];

    $this->load->view('_templates/dashboard/_header.php', $data);
    $this->load->view('report/data');
    $this->load->view('_templates/dashboard/_footer.php');
    }


    public function add()
	{
        $username_id = $this->ion_auth->user()->row();
		$data = [
			'user' 		=> $username_id,
			'judul'		=> 'Add On-Job Training',
			'subjudul'	=> 'Add On-Job Training'
		];
        if($this->ion_auth->is_admin()){
            //Jika admin maka tampilkan semua course
            $data['karyawan'] = $this->job->GetKaryawanList();
        }else{
            //Jika bukan maka course dipilih otomatis sesuai course trainer
            $data['karyawan'] = $this->job->getKaryawanById($username_id->username);
        }

		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('job/add');
		$this->load->view('_templates/dashboard/_footer.php');
	}

	public function detail($id)
	{
		$data = [
			'user'      => $this->ion_auth->user()->row(),
			'judul' 	=> 'On-Job Training',
			'subjudul'  => 'Detail On-Job Training',
			'job'	    => $this->job->GetJobById($id)
		];

		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('job/detail');
		$this->load->view('_templates/dashboard/_footer.php');
	}

	public function input_ojt($id){
		$username_id = $this->ion_auth->user()->row();
		$data = [
			'user' 			=> $username_id,
			'judul'			=> 'Input On-Job Training',
			'subjudul'		=> 'Input On-Job Training',
			'onjobtraining' =>$this->job->GetJobById($id)
		];
		
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('job/inputojt');
		$this->load->view('_templates/dashboard/_footer.php');
	}

public function data()
	{
		$this->output_json($this->report->GetDataReport(), false);
	}



public function save()
	{
		$method = $this->input->post('method', true);
			if ($method === 'add') {
		$karyawan_id = $this->input->post('karyawan_id', true);
        $periode = $this->input->post('periode', true);
        $total_biaya = $this->input->post('total_biaya', true);

        // Validasi Duplicate OJT
        if ($this->job->is_duplicate_ojt($karyawan_id, $periode)) {
            $this->output_json(['status' => false, 'errors' => ['duplicate' => 'OJT untuk periode ini sudah ada']]);
            return;
        }

        // Validasi Total Biaya
        if (!$this->job->is_biaya_valid($total_biaya)) {
            $this->output_json(['status' => false, 'errors' => ['biaya' => 'Total biaya tidak bisa diatas 1 Juta']]);
            return;
        }

        $input = [
            'karyawan_id' => $karyawan_id,
            'periode' => $periode,
            'total_biaya' => $total_biaya,
            'keterangan' => $this->input->post('keterangan', true),
        ];

        $action = $this->job->create('on_job_training', $input);
    	} else if ($method === 'update') {
				$id 			= $this->input->post('id', true);
				$total_biaya	= $this->job->GetTotalBiayaById($id);
				$unit			= $this->input->post('unit_terjual', true);
				$total_ojt		= $total_biaya / $unit;
				$update = [
					'unit_terjual' 	=> $unit,
					'total_ojt' 	=> $total_ojt,
				];
				$action 		= $this->job->update('on_job_training', $update, 'id', $id);
			}

			if ($action) {
				$this->output_json(['status' => true]);
			} else {
				$this->output_json(['status' => false]);
			}
    }

	public function verification_yes()
	{
		$id = $this->input->get('id', true); // Ambil ID On-Job Training
		$verifikasi = 'Terverifikasi'; // Ambil status verifikasi yang dipilih
	
		// Panggil fungsi model Anda untuk menyimpan status verifikasi
		$result = $this->job->saveVerification($id, $verifikasi);
	
		if ($result) {
			$data = [
				'status' => true,
				'msg'	 => 'On Job Training Verified'
			];
		} else {
			$data = [
				'status' => false,
				'msg'	 => 'On Job Training Failed to Verified'
			];
		}
		$this->output_json($data);
	}

	public function verification_no()
	{
		$id = $this->input->get('id', true);
		$verifikasi = 'Ditolak'; // Ambil status verifikasi yang dipilih
	
		// Panggil fungsi model Anda untuk menyimpan status verifikasi
		$result = $this->job->saveVerification($id, $verifikasi);
	
		if ($result) {
			$data = [
				'status' => true,
				'msg'	 => 'On Job Training Verified'
			];
		} else {
			$data = [
				'status' => false,
				'msg'	 => 'On Job Training Failed to Verified'
			];
		}
		$this->output_json($data);
	}


	/**
	 * BAGIAN KARYAWAN
	 */


     public function list()
     {
         $this->akses_karyawan();
 
         $user = $this->ion_auth->user()->row();
         
         $data = [
             'user' 	=> $user,
             'judul'    => 'On-Job Training',
             'subjudul' => 'Data On-Job Training',
         ];
         $this->load->view('_templates/dashboard/_header.php', $data);
         $this->load->view('job/list');
         $this->load->view('_templates/dashboard/_footer.php');
     }
     
     public function list_json()
    {
    $username_id = $this->ion_auth->user()->row();
    $karyawan_id = $this->job->getIdKaryawan($username_id->username)->row()->id_karyawan;
    $list        = $this->job->GetDataJobTrainingById($karyawan_id);
    $this->output_json($list, false);
    }
 
}