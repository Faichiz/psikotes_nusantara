<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Report_model extends CI_Model {

        public function __construct()
        {
            $this->db->query("SET sql_mode=(SELECT REPLACE(@@sql_mode, 'ONLY_FULL_GROUP_BY', ''));");
        }
    
        public function create($table, $data, $batch = false)
        {
            if ($batch === false) {
                $insert = $this->db->insert($table, $data);
            } else {
                $insert = $this->db->insert_batch($table, $data);
            }
            return $insert;
        }
    
        public function update($table, $data, $pk, $id = null, $batch = false)
        {
            if ($batch === false) {
                $insert = $this->db->update($table, $data, array($pk => $id));
            } else {
                $insert = $this->db->update_batch($table, $data, $pk);
            }
            return $insert;
        }
    
        public function delete($table, $data, $pk)
        {
            $this->db->where_in($pk, $data);
            return $this->db->delete($table);
        }

        public function GetDataReport()
        {   
            $this->datatables->select('*');
            $this->datatables->from('report_trainer');
            return $this->datatables->generate();
        }

    //     public function GetDataJobTrainingById($id)
    //     {
    //         $this->datatables->select('a.id, b.nama, a.periode, a.total_biaya, a.verifikasi');
    //         $this->datatables->from('on_job_training a');
    //         $this->datatables->join('karyawan b', 'a.karyawan_id = b.id_karyawan');
    //         $this->datatables->where('karyawan_id',$id);
    //         return $this->datatables->generate();
    //     }

    //     public function GetJobById($id)
    //     {
    //         // $this->db->select('a.id, b.nama, a.periode, a.total_biaya, a.keterangan, a.verifikasi');
    //         $this->db->select('*');
    //         $this->db->from('on_job_training a');
    //         $this->db->join('karyawan b', 'a.karyawan_id = b.id_karyawan');
    //         $this->db->where('id',$id);
    //         return $this->db->get()->row();
    //     }
        
    //     public function is_duplicate_ojt($karyawan_id, $periode)
    //     {
    //         $this->db->where('karyawan_id', $karyawan_id);
    //         $this->db->where('periode', $periode);
    //         $query = $this->db->get('on_job_training');
        
    //         return $query->num_rows() > 0;
    //     }
        
    //     public function is_biaya_valid($total_biaya)
    //     {
    //         return $total_biaya <= 500000;
    //     }
        
    //    public function GetTotalBiayaById($id)
    //     {
    //         $this->db->select('total_biaya');
    //         $this->db->from('on_job_training');
    //         $this->db->where('id', $id);
    //         return $this->db->get()->row()->total_biaya;
    //     }

    //     public function getIdKaryawan($nip)
    //     {
    //         $this->db->select('id_karyawan')->from('karyawan')->where('nip', $nip);
    //         return $this->db->get();
    //     }

    //     public function getKaryawanById($nip)
    //     {
    //         $this->db->select('id_karyawan, nama')->from('karyawan')->where('nip', $nip);
    //         return $this->db->get()->row();
    //     }

    //     public function getKaryawanList()
    //     {
    //         $this->db->select('id_karyawan, nama');
    //         $this->db->from('karyawan');
    //         $query = $this->db->get();
        
    //         if ($query->num_rows() > 0) {
    //             return $query->result();
    //         } else {
    //             return array();
    //         }
    //     }

    //     public function saveVerification($id, $verifikasi)
    //     {
    //         $this->db->where('id', $id);
    //         return $this->db->update('on_job_training', ['verifikasi' => $verifikasi]);
    //     }
}