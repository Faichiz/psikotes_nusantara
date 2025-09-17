<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class HasilAssessment extends CI_Controller {

	public function __construct(){
		parent::__construct();
		if (!$this->ion_auth->logged_in()){
			redirect('auth');
		}
		
		$this->load->library(['datatables']);// Load Library Ignited-Datatables
		$this->load->model('Master_model', 'master');
		$this->load->model('assessment_model', 'assessment');
		
		$this->user = $this->ion_auth->user()->row();
	}

	public function output_json($data, $encode = true)
	{
		if($encode) $data = json_encode($data);
		$this->output->set_content_type('application/json')->set_output($data);
	}

	public function data()
	{
		$nip_trainer = null;
		
		if( $this->ion_auth->in_group('Trainer') ) {
			$nip_trainer = $this->user->username;
		}

		$this->output_json($this->assessment->getHasilassessment($nip_trainer), false);
	}

	public function NilaiMhs($id)
	{
		$this->output_json($this->assessment->HslassessmentById($id, true), false);
	}

	public function index()
	{
		$data = [
			'user' => $this->user,
			'judul'	=> 'Assessment',
			'subjudul'=> 'Assessment results',
		];
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('assessment/hasil');
		$this->load->view('_templates/dashboard/_footer.php');
	}
	
	public function detail($id)
	{
		$assessment = $this->assessment->getassessmentById($id);
		$nilai = $this->assessment->bandingNilai($id);

		$data = [
			'user' => $this->user,
			'judul'	=> 'Assessment',
			'subjudul'=> 'Detail Assessment results',
			'assessment'	=> $assessment,
			'nilai'	=> $nilai
		];

		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('assessment/detail_hasil');
		$this->load->view('_templates/dashboard/_footer.php');
	}

	public function cetak($id)
	{
		$this->load->library('Pdf');

		$mhs 	= $this->assessment->getIdkaryawan($this->user->username);
		$hasil 	= $this->assessment->Hslassessment($id, $mhs->id_karyawan)->row();
		$assessment 	= $this->assessment->getassessmentById($id);
		
		$data = [
			'assessment' => $assessment,
			'hasil' => $hasil,
			'mhs'	=> $mhs
		];
		
		$this->load->view('assessment/cetak', $data);
	}

	public function cetak_detail($id)
	{
		$this->load->library('Pdf');

		$assessment = $this->assessment->getassessmentById($id);
		$nilai = $this->assessment->bandingNilai($id);
		$hasil = $this->assessment->HslassessmentById($id)->result();

		$data = [
			'assessment'	=> $assessment,
			'nilai'	=> $nilai,
			'hasil'	=> $hasil
		];

		$this->load->view('assessment/cetak_detail', $data);
	}
	
}