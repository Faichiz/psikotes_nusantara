</section>
</div>
</div>
<footer class="main-footer">
    <div class="container">
        <?= date('l, d M Y') ?>, <span class="live-clock"><?= date('H:i:s') ?></span>
        <div class="pull-right hidden-xs">
            <b>Psikotes Nusantara Group</b>
        </div>
    </div>
    </footer>
</div>
<script src="<?= base_url() ?>assets/bower_components/jquery/dist/jquery.min.js"></script>

<script src="<?= base_url() ?>assets/bower_components/bootstrap/dist/js/bootstrap.min.js"></script>
<script src="<?= base_url() ?>assets/dist/js/adminlte.min.js"></script>
<script src="<?= base_url() ?>assets/bower_components/pace/pace.min.js"></script>

<script src="<?= base_url() ?>assets/dist/js/app/ujian/edit.js"></script>
<script src="<?= base_url() ?>assets/dist/js/app/ujian/token.js"></script>
<script src="<?= base_url() ?>assets/dist/js/app/ujian/sheet.js"></script>
<script src="<?= base_url() ?>assets/dist/js/app/ujian/add.js"></script>

<script type="text/javascript">
    // Definisikan base_url secara global di sini (SANGAT PENTING!)
    var base_url = '<?php echo base_url(); ?>';

    // Fungsi sisawaktu (GLOBAL - TETAPKAN DI SINI)
    function sisawaktu(tgl_selesai_unix) { 
        var finishTime = parseInt(tgl_selesai_unix) * 1000; 
        var timerElement = $('.sisawaktu'); 
        // Debugging logs (bisa dihapus setelah stabil)
        console.log("--- DEBUG SISAWAKTU START ---");
        console.log("UNIX Timestamp dari PHP (tgl_selesai_unix):", tgl_selesai_unix);
        console.log("finishTime (milidetik):", finishTime);
        console.log("--- DEBUG SISAWAKTU END ---");

        var interval = setInterval(function() {
            var nowInInterval = new Date().getTime(); 
            var distance = finishTime - nowInInterval; 
            var h = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60)); 
            var m = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
            var s = Math.floor((distance % (1000 * 60)) / 1000);
            h = ("0" + h).slice(-2);
            m = ("0" + m).slice(-2);
            s = ("0" + s).slice(-2);
            var cd = h + ":" + m + ":" + s;
            
            if (distance > 0) {
                timerElement.html(cd);
            } else {
                clearInterval(interval); 
                timerElement.html("00:00:00"); 
                // Panggil waktuHabis() HANYA JIKA ITU Halaman Ujian (fungsi ini ada di sheet.js)
                if (typeof waktuHabis === 'function') { 
                    waktuHabis(); 
                } else {
                    // Ini akan terjadi di halaman selain ujian (misal: halaman token). Tidak masalah.
                    console.warn("Waktu habis, tapi fungsi waktuHabis() tidak ditemukan (bukan halaman ujian).");
                    // Anda bisa menambahkan redirect umum ke login atau halaman utama di sini jika ingin.
                }
            }
        }, 1000);
    }

    // Fungsi countdown (tetap seperti aslinya jika masih digunakan untuk elemen .countdown)
    function countdown(t) {
        var time = new Date(t);
        var n = new Date();
        var x = setInterval(function() {
            var now = new Date().getTime();
            var dis = time.getTime() - now;
            var d = Math.floor(dis / (1000 * 60 * 60 * 24));
            var h = Math.floor((dis % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            var m = Math.floor((dis % (1000 * 60 * 60)) / (1000 * 60));
            var s = Math.floor((dis % (1000 * 60)) / (1000));
            d = ("0" + d).slice(-2);
            h = ("0" + h).slice(-2);
            m = ("0" + m).slice(-2);
            s = ("0" + s).slice(-2);
            var cd = d + " Day, " + h + " Hours, " + m + " Minute, " + s + " Second ";
            $('.countdown').html(cd);

            setTimeout(function() {
                location.reload()
            }, dis);
        }, 1000);
    }

    // Fungsi ajaxcsrf (GLOBAL - TETAPKAN DI SINI)
    function ajaxcsrf() {
        var csrfname = '<?= $this->security->get_csrf_token_name() ?>';
        var csrfhash = '<?= $this->security->get_csrf_hash() ?>';
        var csrf = {};
        csrf[csrfname] = csrfhash;
        $.ajaxSetup({
            "data": csrf
        });
    }

    // BLOK $(document).ready() YANG HANYA BERISI LIVE CLOCK
    $(document).ready(function() {
        setInterval(function() {
            var date = new Date();
            var h = date.getHours(),
                m = date.getMinutes(),
                s = date.getSeconds();
            h = ("0" + h).slice(-2);
            m = ("0" + m).slice(-2);
            s = ("0" + s).slice(-2);

            var time = h + ":" + m + ":" + s;
            $('.live-clock').html(time);
        }, 1000);
    });
</script>

<?php
// Definisikan variabel $is_actual_exam_page
$is_actual_exam_page = false;

// Periksa apakah segment 1 adalah 'ujian'
if ($this->uri->segment(1) === 'ujian') {
    $segment2 = $this->uri->segment(2);
    $get_key = $this->input->get('key');

    // Sesuaikan kondisi ini dengan URL halaman ujian Anda yang sebenarnya
    // Contoh:
    // Jika halaman ujian Anda adalah http://localhost/psikotes-nusantara/ujian/index
    // ATAU http://localhost/psikotes-nusantara/ujian/start
    // ATAU http://localhost/psikotes-nusantara/ujian?key=some_value
    if ($segment2 === 'index' || $segment2 === 'start' || ($segment2 === null && $get_key !== null) ) {
        $is_actual_exam_page = true;
    }
    // Tambahkan kondisi lain jika ada URL ujian yang berbeda (misal: 'ujian/tryout')
    // if ($segment2 === 'tryout') { $is_actual_exam_page = true; }
}

if ($is_actual_exam_page) {
    echo '<script src="' . base_url() . 'assets/dist/js/app/ujian/sheet.js"></script>';
}
?>
</body>
</html>