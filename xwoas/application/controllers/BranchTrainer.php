<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class BranchTrainer extends CI_Controller {

	public function __construct(){
		parent::__construct();
		if (!$this->ion_auth->logged_in()){
			redirect('auth');
		}else if (!$this->ion_auth->is_admin()){
			show_error('Only Administrators are authorized to access this page, <a href="'.base_url('dashboard').'">Back to main menu</a>', 403, 'Forbidden Access');
		}
		$this->load->library(['datatables', 'form_validation']);// Load Library Ignited-Datatables
		$this->load->model('Master_model', 'master');
		$this->form_validation->set_error_delimiters('','');
	}

	public function output_json($data, $encode = true)
	{
        if($encode) $data = json_encode($data);
        $this->output->set_content_type('application/json')->set_output($data);
    }

    public function index()
	{
		$data = [
			'user' => $this->ion_auth->user()->row(),
			'judul'	=> 'Trainer Branch',
			'subjudul'=> 'Data Trainer Branch'
		];
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('relasi/branchtrainer/data');
		$this->load->view('_templates/dashboard/_footer.php');
    }

    public function data()
    {
        $this->output_json($this->master->getbranchtrainer(), false);
	}
	
	public function add()
	{
		$data = [
			'user' 		=> $this->ion_auth->user()->row(),
			'judul'		=> 'Add Trainer Branch',
			'subjudul'	=> 'Add Trainer Branch Data',
			'trainer'		=> $this->master->getAlltrainer(),
			'branch'	    => $this->master->getAllbranch()
		];
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('relasi/branchtrainer/add');
		$this->load->view('_templates/dashboard/_footer.php');
	}

	public function edit($id)
	{
		$data = [
			'user' 			=> $this->ion_auth->user()->row(),
			'judul'			=> 'Edit Class Lecturer',
			'subjudul'		=> 'Edit Trainer Branch Data',
			'trainer'			=> $this->master->gettrainerById($id),
			'id_trainer'		=> $id,
			'all_branch'	    => $this->master->getAllbranch(),
			'branch'		    => $this->master->getbranchBytrainer($id)
		];
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('relasi/branchtrainer/edit');
		$this->load->view('_templates/dashboard/_footer.php');
	}

	public function save()
	{
		$method = $this->input->post('method', true);
		$this->form_validation->set_rules('trainer_id', 'Trai', 'required');
		$this->form_validation->set_rules('branch_id[]', 'Class', 'required');
	
		if($this->form_validation->run() == FALSE){
			$data = [
				'status'	=> false,
				'errors'	=> [
					'trainer_id' => form_error('trainer_id'),
					'branch_id[]' => form_error('branch_id[]'),
				]
			];
			$this->output_json($data);
		}else{
			$trainer_id = $this->input->post('trainer_id', true);
			$branch_id = $this->input->post('branch_id', true);
			$input = [];
			foreach ($branch_id as $key => $val) {
				$input[] = [
					'trainer_id'  => $trainer_id,
					'branch_id' => $val
				];
			}
			if($method==='add'){
				$action = $this->master->create('branch_trainer', $input, true);
			}else if($method==='edit'){
				$id = $this->input->post('trainer_id', true);
				$this->master->delete('branch_trainer', $id, 'trainer_id');
				$action = $this->master->create('branch_trainer', $input, true);
			}
			$data['status'] = $action ? TRUE : FALSE ;
		}
		$this->output_json($data);
	}

	public function delete()
    {
        $chk = $this->input->post('checked', true);
        if(!$chk){
            $this->output_json(['status'=>false]);
        }else{
            if($this->master->delete('branch_trainer', $chk, 'trainer_id')){
                $this->output_json(['status'=>true, 'total'=>count($chk)]);
            }
        }
	}
}