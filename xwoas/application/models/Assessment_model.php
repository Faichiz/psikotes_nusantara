<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Assessment_model extends CI_Model {
    
    public function getDataAssessment($id)
    {
        $this->datatables->select('a.id_assessment, a.token, a.nama_assessment, b.nama_course, a.jumlah_soal, CONCAT(a.tgl_mulai, " <br/> (", a.waktu, " Minute)") as waktu, a.jenis');
        $this->datatables->from('m_assessment a');
        $this->datatables->join('course b', 'a.course_id = b.id_course');
        if($id!==null){
            $this->datatables->where('trainer_id', $id);
        }
        return $this->datatables->generate();
    }
    
    public function getListAssessment($id, $branch)
    {
        $this->datatables->select("a.id_assessment, e.nama_trainer, d.nama_branch, a.nama_assessment, b.nama_course, a.jumlah_soal, CONCAT(a.tgl_mulai, ' <br/> (', a.waktu, ' Minute)') as waktu,  (SELECT COUNT(id) FROM h_assessment h WHERE h.karyawan_id = {$id} AND h.assessment_id = a.id_assessment) AS ada");
        $this->datatables->from('m_assessment a');
        $this->datatables->join('course b', 'a.course_id = b.id_course');
        $this->datatables->join('branch_trainer c', "a.trainer_id = c.trainer_id");
        $this->datatables->join('branch d', 'c.branch_id = d.id_branch');
        $this->datatables->join('trainer e', 'e.id_trainer = c.trainer_id');
        $this->datatables->where('d.id_branch', $branch);
        return $this->datatables->generate();
    }

    public function getAssessmentById($id)
    {
        $this->db->select('*');
        $this->db->from('m_assessment a');
        $this->db->join('trainer b', 'a.trainer_id=b.id_trainer');
        $this->db->join('course c', 'a.course_id=c.id_course');
        $this->db->where('id_assessment', $id);
        return $this->db->get()->row();
    }

    public function getIdTrainer($nip)
    {
        $this->db->select('id_trainer, nama_trainer')->from('trainer')->where('nip', $nip);
        return $this->db->get()->row();
    }

    public function getJumlahSoal($trainer)
    {
        $this->db->select('COUNT(id_soal) as jml_soal');
        $this->db->from('tb_soal');
        $this->db->where('trainer_id', $trainer);
        return $this->db->get()->row();
    }

    public function getIdKaryawan($nip)
    {
        $this->db->select('*');
        $this->db->from('karyawan a');
        $this->db->join('branch b', 'a.branch_id=b.id_branch');
        $this->db->join('departemen c', 'b.departemen_id=c.id_departemen');
        $this->db->where('nip', $nip);
        return $this->db->get()->row();
    }

    public function HslAssessment($id, $mhs)
    {
        $this->db->select('*, UNIX_TIMESTAMP(tgl_selesai) as waktu_habis');
        $this->db->from('h_assessment');
        $this->db->where('assessment_id', $id);
        $this->db->where('karyawan_id', $mhs);
        return $this->db->get();
    }

    public function getSoal($id)
    {
        $assessment = $this->getAssessmentById($id);
        $order = $assessment->jenis==="Random" ? 'rand()' : 'id_soal';

        $this->db->select('id_soal, soal, file, tipe_file, opsi_a, opsi_b, opsi_c, opsi_d, opsi_e, jawaban');
        $this->db->from('tb_soal');
        $this->db->where('trainer_id', $assessment->trainer_id);
        $this->db->where('course_id', $assessment->course_id);
        $this->db->order_by($order);
        $this->db->limit($assessment->jumlah_soal);
        return $this->db->get()->result();
    }

    public function ambilSoal($pc_urut_soal1, $pc_urut_soal_arr)
    {
        $this->db->select("*, {$pc_urut_soal1} AS jawaban");
        $this->db->from('tb_soal');
        $this->db->where('id_soal', $pc_urut_soal_arr);
        return $this->db->get()->row();
    }

    public function getJawaban($id_tes)
    {
        $this->db->select('list_jawaban');
        $this->db->from('h_assessment');
        $this->db->where('id', $id_tes);
        return $this->db->get()->row()->list_jawaban;
    }

    public function getHasilAssessment($nip = null)
    {
        $this->datatables->select('b.id_assessment, b.nama_assessment, b.jumlah_soal, CONCAT(b.waktu, " Minute") as waktu, b.tgl_mulai');
        $this->datatables->select('c.nama_course, d.nama_trainer');
        $this->datatables->from('h_assessment a');
        $this->datatables->join('m_assessment b', 'a.assessment_id = b.id_assessment');
        $this->datatables->join('course c', 'b.course_id = c.id_course');
        $this->datatables->join('trainer d', 'b.trainer_id = d.id_trainer');
        $this->datatables->group_by('b.id_assessment');
        if($nip !== null){
            $this->datatables->where('d.nip', $nip);
        }
        return $this->datatables->generate();
    }

    public function HslAssessmentById($id, $dt=false)
    {
        if($dt===false){
            $db = "db";
            $get = "get";
        }else{
            $db = "datatables";
            $get = "generate";
        }
        
        $this->$db->select('d.id, a.nama, b.nama_branch, c.nama_departemen, d.jml_benar, d.nilai');
        $this->$db->from('karyawan a');
        $this->$db->join('branch b', 'a.branch_id=b.id_branch');
        $this->$db->join('departemen c', 'b.departemen_id=c.id_departemen');
        $this->$db->join('h_assessment d', 'a.id_karyawan=d.karyawan_id');
        $this->$db->where(['d.assessment_id' => $id]);
        return $this->$db->$get();
    }

    public function bandingNilai($id)
    {
        $this->db->select_min('nilai', 'min_nilai');
        $this->db->select_max('nilai', 'max_nilai');
        $this->db->select_avg('FORMAT(FLOOR(nilai),0)', 'avg_nilai');
        $this->db->where('assessment_id', $id);
        return $this->db->get('h_assessment')->row();
    }

}