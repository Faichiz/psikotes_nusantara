<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Saw extends CI_Controller {

	public function __construct(){
		parent::__construct();
		if (!$this->ion_auth->logged_in()){
			redirect('auth');
		}
		
		$this->load->library(['datatables']);// Load Library Ignited-Datatables
		$this->load->model('Master_model', 'master');
		$this->load->model('Saw_model', 'saw');
		
		$this->user = $this->ion_auth->user()->row();
	}

	public function output_json($data, $encode = true)
	{
		if($encode) $data = json_encode($data);
		$this->output->set_content_type('application/json')->set_output($data);
	}

	public function data()
	{
		$nip_dosen = null;
		
		if( $this->ion_auth->in_group('Rekruter') ) {
			$nip_dosen = $this->user->username;
		}

		$this->output_json($this->saw->getHasilUjian($nip_dosen), false);
	}

	public function NilaiMhs($id)
	{
		$this->output_json($this->saw->HslUjianById($id, true), false);
	}

	public function index()
	{
		$data = [
			'user' => $this->user,
			'judul'	=> 'Saw',
			'subjudul'=> 'Pilih Psikotes',
		];
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('hitungsaw/Saw');
		$this->load->view('_templates/dashboard/_footer.php');
	}
	
	public function detail($id)
	{
		$saw = $this->saw->getUjianById($id);
		$nilai = $this->saw->bandingNilai($id);

		$data = [
			'user' => $this->user,
			'judul'	=> 'Saw',
			'subjudul'=> 'Detail Saw results',
			'saw'	=> $saw,
			'nilai'	=> $nilai
		];

		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('hitungsaw/detail_saw');
		$this->load->view('_templates/dashboard/_footer.php');
	}
	
	public function hitungSaw()
	{
		$data = [
			'user' 		=> $this->ion_auth->user()->row(),
			'judul'		=> 'Generate SAW',
			'subjudul'	=> 'Menghitung SAW',
			'kriteria'	=> 3,
			'Psikotes'=> $this->saw->getAllUjian()
		];
		$this->load->view('_templates/dashboard/_header.php', $data);
		$this->load->view('hitungsaw/saw_input.php');
		$this->load->view('_templates/dashboard/_footer.php');
	}

	public function hitungSawDetail()
{
    $bobot = $this->input->post('bobot', true);
    $mode = $this->input->post('mode', true);
    $ujian_id = $this->input->post('ujian_id', true);
    $mahasiswa = $this->saw->getMahasiswa();
	$this->db->truncate('h_saw');
	if ($mode == 'count') {
		if (is_array($ujian_id) && count($ujian_id) > 0) {		
		 // Array untuk menyimpan nilai preferensi untuk setiap mahasiswa.
		$nilai_tertinggi = null;
		$mahasiswa_tertinggi = null;
		$nilai_preferensi = [];
        foreach ($mahasiswa as $m) {
			$nilai_hasil=[];

            for ($i = 1; $i <= count($ujian_id); $i++) {
				$id = $ujian_id[$i];
                $bobot_saw = $bobot[$i];
                $bobot_saw = $bobot_saw * 1 / 100;
                $nilai = $this->saw->getUjianByIdMahasiswa($id, $m->id_mahasiswa);
                $normal = $this->saw->getMaxUjianById($id);
                $nilai_hasil[$i] = ($nilai / $normal) * $bobot_saw ;
		}
		$nilai_hasil_yolo=array_sum($nilai_hasil);		
		$nilai_preferensi[$m->id_mahasiswa] = $nilai_hasil_yolo;// Simpan nilai preferensi untuk mahasiswa saat ini.
		if ($nilai_tertinggi === null || $nilai_hasil_yolo > $nilai_tertinggi) {
            $nilai_tertinggi = $nilai_hasil_yolo;
            $mahasiswa_tertinggi = $m;
		}
		$data_nilai = array(
                    'id_mahasiswa' => $m->id_mahasiswa,
                    'nama' => $m->nama,
                    'Preferensi' => $nilai_hasil_yolo
		);
		$this->db->insert('h_saw', $data_nilai);
	}
	
            // Simpan nilai_hasil sebagai nilai preferensi untuk mahasiswa saat ini
            // Misalnya, kamu bisa menyimpannya ke dalam database atau array, tergantung kebutuhan aplikasi kamu.
            // Kamu bisa menampilkan nilai_hasil untuk melihat hasilnya.
        }
		
    }
	
	$data = [
        'user' => $this->ion_auth->user()->row(),
        'judul' => 'Generate SAW',
        'subjudul' => 'Menghitung SAW',
        'psikotes' => $this->saw->getAllUjian(),
        'mahasiswa' => $mahasiswa, // Sertakan array $mahasiswa yang sudah diperbarui dengan nilai preferensi.
		'nilai_preferensi' => $nilai_preferensi,
		'nilai_tertinggi' => $nilai_tertinggi,
		'mahasiswa_tertinggi' => $mahasiswa_tertinggi
    ];

    $this->load->view('_templates/dashboard/_header.php', $data);
    $this->load->view('hitungsaw/detail_saw.php', $data);
    $this->load->view('_templates/dashboard/_footer.php');

}

public function cetakPDF()
	{
	$this->load->library('Pdf');
	$hasil = $this->saw->buatPDF();

    // Panggil fungsi hitungSawDetail untuk mendapatkan data yang dibutuhkan
    $data = [
        'hasil' => $hasil,
	];

    // Load view hitungsaw/cetak_detail dengan data yang telah dihitung
    $this->load->view('hitungsaw/cetak_detail', $data);
	}
}