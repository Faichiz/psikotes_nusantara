<div class="callout callout-info">
    <h4>Exam Rules!</h4>
    <p>Do it by yourself</p>
</div>
<div class="box box-primary">
    <div class="box-header with-border">
        <h3 class="box-title">Confirm Data</h3>
    </div>
    <div class="box-body">
        <span id="id_ujian" data-key="<?=$encrypted_id?>"></span>
        <div class="row">
            <div class="col-sm-6">
                <table class="table table-bordered">
                    <tr>
                        <th>Name</th>
                        <td><?=$mhs->nama?></td>
                    </tr>
                    <tr>
                        <th>Rekruter</th>
                        <td><?=$ujian->nama_dosen?></td>
                    </tr>
                    <tr>
                        <th>Branch/Departmen</th>
                        <td><?=$mhs->nama_kelas?> / <?=$mhs->nama_jurusan?></td>
                    </tr>
                    <tr>
                        <th>Psikotes Name</th>
                        <td><?=$ujian->nama_ujian?></td>
                    </tr>
                    <tr>
                        <th>Number of Questions</th>
                        <td><?=$ujian->jumlah_soal?></td>
                    </tr>
                    <tr>
                        <th>Time</th>
                        <td><?=$ujian->waktu?> Minute</td>
                    </tr>
                    <tr>
                        <th>Late</th>
                        <td>
                            <?=date('d M Y', strtotime($ujian->terlambat))?> 
                            <?=date('h:i A', strtotime($ujian->terlambat))?>
                        </td>
                    </tr>
                    <tr>
                        <th style="vertical-align:middle">Token</th>
                        <td>
                            <input autocomplete="off" id="token" placeholder="Token" type="text" class="input-sm form-control">
                        </td>
                    </tr>
                </table>
            </div>
            <div class="col-sm-6">
                <div class="box box-solid">
                    <div class="box-body pb-0">
                        <div class="callout callout-info">
                            <p>
                            The time to take the test is when the "START" button is green.
                            </p>
                        </div>
                        
                        <button id="btncek" data-id="<?=$ujian->id_ujian?>" class="btn btn-success btn-lg mb-4">
                            <i class="fa fa-pencil"></i> Start
                        </button>
                        </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
$(document).ready(function() {
    // Check for 'belum_waktu' flashdata
    <?php if($this->session->flashdata('belum_waktu')) : ?>
        Swal.fire({
            icon: 'warning',
            title: 'Perhatian!',
            text: '<?= $this->session->flashdata('belum_waktu') ?>',
            confirmButtonText: 'Oke'
        });
    <?php endif; ?>

    // Check for 'sudah_berakhir' flashdata
    <?php if($this->session->flashdata('sudah_berakhir')) : ?>
        Swal.fire({
            icon: 'error', // atau 'warning', 'error' tergantung preferensi Anda
            title: 'Waktu Habis!',
            text: '<?= $this->session->flashdata('sudah_berakhir') ?>',
            confirmButtonText: 'Oke',
            // Opsional: Redirect ke halaman daftar ujian setelah user klik 'Oke'
            // timer: 3000, // Pop-up hilang otomatis setelah 3 detik
            // timerProgressBar: true,
        }).then((result) => {
            if (result.isConfirmed || result.dismiss === Swal.DismissReason.timer) {
                window.location.href = '<?= base_url("ujian/list") ?>'; // Redirect ke daftar ujian
            }
        });
    <?php endif; ?>

    // Check for 'error_ujian' flashdata (jika ID tidak valid)
    <?php if($this->session->flashdata('error_ujian')) : ?>
        Swal.fire({
            icon: 'error',
            title: 'Kesalahan!',
            text: '<?= $this->session->flashdata('error_ujian') ?>',
            confirmButtonText: 'Oke'
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = '<?= base_url("ujian/list") ?>';
            }
        });
    <?php endif; ?>
    // PENTING: Jika kode di token.js bergantung pada elemen DOM yang sudah siap,
    // dan tidak menyebabkan error lain, biarkan di sini.
    // Jika ada error JavaScript lain setelah ini, mungkin token.js perlu dimuat di luar ready function.
    // Untuk saat ini, kita anggap aman di sini.
    // Kode dari token.js akan dieksekusi setelah DOM siap.
    // Anda bisa meletakkan konten dari token.js langsung di sini, atau biarkan seperti ini jika itu hanya memanggil fungsi-fungsi.
});
</script>

<script src="<?=base_url()?>assets/dist/js/app/ujian/token.js"></script>