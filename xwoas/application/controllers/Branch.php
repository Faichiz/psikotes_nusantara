<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Branch extends CI_Controller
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
			'judul'	=> 'Branch',
			'subjudul' => 'Data Branch'
		];
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('master/branch/data');
		$this->load->view('_templates/dashboard/_footer.php');
	}

	public function data()
	{
		$this->output_json($this->master->getDatabranch(), false);
	}

	public function add()
	{
		$data = [
			'user' 		=> $this->ion_auth->user()->row(),
			'judul'		=> 'Add Branch',
			'subjudul'	=> 'Add Data Branch',
			'banyak'	=> $this->input->post('banyak', true),
			'departemen'	=> $this->master->getAlldepartemen()
		];
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('master/branch/add');
		$this->load->view('_templates/dashboard/_footer.php');
	}

	public function edit()
	{
		$chk = $this->input->post('checked', true);
		if (!$chk) {
			redirect('admin/branch');
		} else {
			$branch = $this->master->getbranchById($chk);
			$data = [
				'user' 		=> $this->ion_auth->user()->row(),
				'judul'		=> 'Edit Branch',
				'subjudul'	=> 'Edit Data Branch',
				'departemen'	=> $this->master->getAlldepartemen(),
				'branch'		=> $branch
			];
			$this->load->view('_templates/dashboard/_header.php', $data);
			$this->load->view('master/branch/edit');
			$this->load->view('_templates/dashboard/_footer.php');
		}
	}

	public function save()
	{
		$rows = count($this->input->post('nama_branch', true));
		$mode = $this->input->post('mode', true);
		for ($i = 1; $i <= $rows; $i++) {
			$nama_branch 	= 'nama_branch[' . $i . ']';
			$departemen_id 	= 'departemen_id[' . $i . ']';
			$this->form_validation->set_rules($nama_branch, 'Branch', 'required');
			$this->form_validation->set_rules($departemen_id, 'Dept.', 'required');
			$this->form_validation->set_message('required', '{field} Required');

			if ($this->form_validation->run() === FALSE) {
				$error[] = [
					$nama_branch 	=> form_error($nama_branch),
					$departemen_id 	=> form_error($departemen_id),
				];
				$status = FALSE;
			} else {
				if ($mode == 'add') {
					$insert[] = [
						'nama_branch' 	=> $this->input->post($nama_branch, true),
						'departemen_id' 	=> $this->input->post($departemen_id, true)
					];
				} else if ($mode == 'edit') {
					$update[] = array(
						'id_branch'		=> $this->input->post('id_branch[' . $i . ']', true),
						'nama_branch' 	=> $this->input->post($nama_branch, true),
						'departemen_id' 	=> $this->input->post($departemen_id, true)
					);
				}
				$status = TRUE;
			}
		}
		if ($status) {
			if ($mode == 'add') {
				$this->master->create('branch', $insert, true);
				$data['insert']	= $insert;
			} else if ($mode == 'edit') {
				$this->master->update('branch', $update, 'id_branch', null, true);
				$data['update'] = $update;
			}
		} else {
			if (isset($error)) {
				$data['errors'] = $error;
			}
		}
		$data['status'] = $status;
		$this->output_json($data);
	}

	public function delete()
	{
		$chk = $this->input->post('checked', true);
		if (!$chk) {
			$this->output_json(['status' => false]);
		} else {
			if ($this->master->delete('branch', $chk, 'id_branch')) {
				$this->output_json(['status' => true, 'total' => count($chk)]);
			}
		}
	}

	public function branch_by_departemen($id)
	{
		$data = $this->master->getbranchBydepartemen($id);
		$this->output_json($data);
	}

	public function import($import_data = null)
	{
		$data = [
			'user' => $this->ion_auth->user()->row(),
			'judul'	=> 'Branch',
			'subjudul' => 'Import Branch',
			'departemen' => $this->master->getAlldepartemen()
		];
		if ($import_data != null) $data['import'] = $import_data;

		$this->load->view('_templates/dashboard/_header', $data);
		$this->load->view('master/branch/import');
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
					'branch' => $sheetData[$i][0],
					'departemen' => $sheetData[$i][1]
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
			$data[] = ['nama_branch' => $d->branch, 'departemen_id' => $d->departemen];
		}

		$save = $this->master->create('branch', $data, true);
		if ($save) {
			redirect('branch');
		} else {
			redirect('branch/import');
		}
	}
}
