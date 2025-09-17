<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Trainer extends CI_Controller
{

	public function __construct()
	{
		parent::__construct();
		if (!$this->ion_auth->logged_in()) {
			redirect('auth');
		} else if (!$this->ion_auth->is_admin()) {
			show_error('Only Administrators are authorized to access this page, <a href="' . base_url('dashboard') . '">Back to main menu</a>', 403, 'Forbidden Access');
		}
		$this->load->library(['datatables', 'form_validation']); // Load Library Ignited-Datatables
		$this->load->model('Master_model', 'master');
		$this->form_validation->set_error_delimiters('', '');
	}

	public function output_json($data, $encode = true)
	{
		if ($encode) $data = json_encode($data);
		$this->output->set_content_type('application/json')->set_output($data);
	}

	public function index()
	{
		$data = [
			'user' => $this->ion_auth->user()->row(),
			'judul'	=> 'Trainer',
			'subjudul' => 'Trainer Data'
		];
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('master/trainer/data');
		$this->load->view('_templates/dashboard/_footer.php');
	}

	public function data()
	{
		$this->output_json($this->master->getDatatrainer(), false);
	}

	public function add()
	{
		$data = [
			'user' => $this->ion_auth->user()->row(),
			'judul'	=> 'Add Trainer',
			'subjudul' => 'Add Trainer Data',
			'course'	=> $this->master->getAllcourse()
		];
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('master/trainer/add');
		$this->load->view('_templates/dashboard/_footer.php');
	}

	public function edit($id)
	{
		$data = [
			'user' 		=> $this->ion_auth->user()->row(),
			'judul'		=> 'Edit Trainer',
			'subjudul'	=> 'Edit Trainer Data',
			'course'	=> $this->master->getAllcourse(),
			'data' 		=> $this->master->gettrainerById($id)
		];
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('master/trainer/edit');
		$this->load->view('_templates/dashboard/_footer.php');
	}

	public function save()
	{
		$method 	= $this->input->post('method', true);
		$id_trainer 	= $this->input->post('id_trainer', true);
		$nip 		= $this->input->post('nip', true);
		$nama_trainer = $this->input->post('nama_trainer', true);
		$email 		= $this->input->post('email', true);
		$course 	= $this->input->post('course', true);
		if ($method == 'add') {
			$u_nip = '|is_unique[trainer.nip]';
			$u_email = '|is_unique[trainer.email]';
		} else {
			$dbdata 	= $this->master->gettrainerById($id_trainer);
			$u_nip		= $dbdata->nip === $nip ? "" : "|is_unique[trainer.nip]";
			$u_email	= $dbdata->email === $email ? "" : "|is_unique[trainer.email]";
		}
		$this->form_validation->set_rules('nip', 'NIP', 'required|numeric|trim|min_length[8]|max_length[12]' . $u_nip);
		$this->form_validation->set_rules('nama_trainer', 'Nama trainer', 'required|trim|min_length[3]|max_length[50]');
		$this->form_validation->set_rules('email', 'Email', 'required|trim|valid_email' . $u_email);
		$this->form_validation->set_rules('course', 'Mata Kuliah', 'required');

		if ($this->form_validation->run() == FALSE) {
			$data = [
				'status'	=> false,
				'errors'	=> [
					'nip' => form_error('nip'),
					'nama_trainer' => form_error('nama_trainer'),
					'email' => form_error('email'),
					'course' => form_error('course'),
				]
			];
			$this->output_json($data);
		} else {
			$input = [
				'nip'			=> $nip,
				'nama_trainer' 	=> $nama_trainer,
				'email' 		=> $email,
				'course_id' 	=> $course
			];
			if ($method === 'add') {
				$action = $this->master->create('trainer', $input);
			} else if ($method === 'edit') {
				$action = $this->master->update('trainer', $input, 'id_trainer', $id_trainer);
			}

			if ($action) {
				$this->output_json(['status' => true]);
			} else {
				$this->output_json(['status' => false]);
			}
		}
	}

	public function delete()
	{
		$chk = $this->input->post('checked', true);
		if (!$chk) {
			$this->output_json(['status' => false]);
		} else {
			if ($this->master->delete('trainer', $chk, 'id_trainer')) {
				$this->output_json(['status' => true, 'total' => count($chk)]);
			}
		}
	}

	public function create_user()
	{
		$id = $this->input->get('id', true);
		$data = $this->master->gettrainerById($id);
		$nama = explode(' ', $data->nama_trainer);
		$first_name = $nama[0];
		$last_name = end($nama);

		$username = $data->nip;
		$password = $data->nip;
		$email = $data->email;
		$additional_data = [
			'first_name'	=> $first_name,
			'last_name'		=> $last_name
		];
		$group = array('2'); // Sets user to trainer.

		if ($this->ion_auth->username_check($username)) {
			$data = [
				'status' => false,
				'msg'	 => 'Username is not available (already used).'
			];
		} else if ($this->ion_auth->email_check($email)) {
			$data = [
				'status' => false,
				'msg'	 => 'Email is not available (already in use).'
			];
		} else {
			$this->ion_auth->register($username, $password, $email, $additional_data, $group);
			$data = [
				'status'	=> true,
				'msg'	 => 'User created successfully. NIP is used as a password at login.'
			];
		}
		$this->output_json($data);
	}

	public function import($import_data = null)
	{
		$data = [
			'user' => $this->ion_auth->user()->row(),
			'judul'	=> 'Trainer',
			'subjudul' => 'Import Trainer Data',
			'course' => $this->master->getAllcourse()
		];
		if ($import_data != null) $data['import'] = $import_data;

		$this->load->view('_templates/dashboard/_header', $data);
		$this->load->view('master/trainer/import');
		$this->load->view('_templates/dashboard/_footer');
	}
	public function preview()
	{
		$config['upload_path']		= './uploads/import/';
		$config['allowed_types']	= 'xls|xlsx|csv';
		$config['max_size']			= 2048;
		$config['encrypt_name']		= true;

		$this->load->library('upload', $config);

		if (!$this->upload->do_upload('upload_file')) {
			$error = $this->upload->display_errors();
			echo $error;
			die;
		} else {
			$file = $this->upload->data('full_path');
			$ext = $this->upload->data('file_ext');

			switch ($ext) {
				case '.xlsx':
					$reader = new \PhpOffice\PhpSpreadsheet\Reader\Xlsx();
					break;
				case '.xls':
					$reader = new \PhpOffice\PhpSpreadsheet\Reader\Xls();
					break;
				case '.csv':
					$reader = new \PhpOffice\PhpSpreadsheet\Reader\Csv();
					break;
				default:
					echo "unknown file ext";
					die;
			}

			$spreadsheet = $reader->load($file);
			$sheetData = $spreadsheet->getActiveSheet()->toArray();
			$data = [];
			for ($i = 1; $i < count($sheetData); $i++) {
				$data[] = [
					'nip' => $sheetData[$i][0],
					'nama_trainer' => $sheetData[$i][1],
					'email' => $sheetData[$i][2],
					'course_id' => $sheetData[$i][3]
				];
			}

			unlink($file);

			$this->import($data);
		}
	}

	public function do_import()
	{
		$input = json_decode($this->input->post('data', true));
		$data = [];
		foreach ($input as $d) {
			$data[] = [
				'nip' => $d->nip,
				'nama_trainer' => $d->nama_trainer,
				'email' => $d->email,
				'course_id' => $d->course_id
			];
		}

		$save = $this->master->create('trainer', $data, true);
		if ($save) {
			redirect('trainer');
		} else {
			redirect('trainer/import');
		}
	}
}
