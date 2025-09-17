// assets/dist/js/app/ujian/sheet.js

// Variabel global (akan didefinisikan di view PHP halaman ujian yang memuat sheet.js)
// var id_tes;
// var total_widget;
// var base_url; // Ini akan diambil dari _footer.php

// Fungsi Pembantu untuk Mengambil Data Form
function getFormData($form) {
    var unindexed_array = $form.serializeArray();
    var indexed_array = {};
    $.map(unindexed_array, function(n, i) {
        indexed_array[n['name']] = n['value'];
    });
    return indexed_array;
}

// Fungsi Utama Navigasi Soal
function buka(id_widget) {
    $(".next").attr('rel', (id_widget + 1));
    $(".back").attr('rel', (id_widget - 1));
    $(".ragu_ragu").attr('rel', (id_widget));
    cek_status_ragu(id_widget);
    cek_terakhir(id_widget);

    $("#soalke").html(id_widget);

    $(".step").hide();
    $("#widget_" + id_widget).show();

    simpan(); // Panggil simpan setiap kali soal dibuka
}

// Fungsi Tombol Berikutnya
function next() {
    var berikutnya = $(".next").attr('rel');
    berikutnya = parseInt(berikutnya);
    
    // Pastikan total_widget terdefinisi
    if (typeof total_widget === 'undefined') {
        total_widget = parseInt($("#jml_soal").val());
    }
    berikutnya = berikutnya > total_widget ? total_widget : berikutnya;

    $("#soalke").html(berikutnya);

    $(".next").attr('rel', (berikutnya + 1));
    $(".back").attr('rel', (berikutnya - 1));
    $(".ragu_ragu").attr('rel', (berikutnya));
    cek_status_ragu(berikutnya);
    cek_terakhir(berikutnya); // Ini akan menangani tampilan tombol next/back/selesai

    $(".step").hide();
    $("#widget_" + berikutnya).show();

    simpan();
}

// Fungsi Tombol Kembali
function back() {
    var back = $(".back").attr('rel');
    back = parseInt(back);
    back = back < 1 ? 1 : back;

    $("#soalke").html(back);

    $(".back").attr('rel', (back - 1));
    $(".next").attr('rel', (back + 1));
    $(".ragu_ragu").attr('rel', (back));
    cek_status_ragu(back);
    cek_terakhir(back); // Ini akan menangani tampilan tombol next/back/selesai

    $(".step").hide();
    $("#widget_" + back).show();
    
    simpan();
}

// Fungsi untuk menandai ragu-ragu
function tidak_jawab() {
    var id_step = $(".ragu_ragu").attr('rel');
    var status_ragu = $("#rg_" + id_step).val();

    if (status_ragu == "N") {
        $("#rg_" + id_step).val('Y');
        $("#btn_soal_" + id_step).removeClass('btn-success btn-default'); // Hapus keduanya
        $("#btn_soal_" + id_step).addClass('btn-primary'); // Primary untuk ragu-ragu
    } else {
        $("#rg_" + id_step).val('N');
        $("#btn_soal_" + id_step).removeClass('btn-primary');
        // Asumsi jika sudah dijawab, warnanya hijau. Jika belum, warnanya default.
        var jawab = $('input[name="opsi_' + id_step + '"]:checked').val();
        if (jawab !== undefined && jawab !== "") {
            $("#btn_soal_" + id_step).addClass('btn-success');
        } else {
            $("#btn_soal_" + id_step).addClass('btn-default');
        }
    }
    cek_status_ragu(id_step);
    simpan();
}

// Fungsi cek status ragu di tombol ragu-ragu
function cek_status_ragu(id_soal) {
    var status_ragu = $("#rg_" + id_soal).val();
    if (status_ragu == "N") {
        $(".ragu_ragu").html('Ragu-ragu'); 
    } else {
        $(".ragu_ragu").html('Tidak Ragu-ragu');
    }
}

// Fungsi cek apakah soal terakhir dan atur visibility tombol
function cek_terakhir(id_soal) {
    var jml_soal = $("#jml_soal").val();
    jml_soal = parseInt(jml_soal); // Total soal, bukan (total-1)

    if (id_soal === jml_soal) { // Jika soal saat ini adalah soal terakhir
        $('.next').hide();
        $(".selesai").show();
    } else {
        $('.next').show();
        $(".selesai").hide();
    }

    if (id_soal === 1) { // Jika soal saat ini adalah soal pertama
        $(".back").hide();
    } else {
        $(".back").show();
    }
}

// Fungsi simpan jawaban sementara (update tampilan panel navigasi)
function simpan_sementara() {
    var f_asal = $("#ujian"); 
    var form = getFormData(f_asal);
    var jml_soal_val = $("#jml_soal").val(); // Ambil dari hidden input
    var jml_soal = parseInt(jml_soal_val);

    var hasil_jawaban = "";

    for (var i = 1; i <= jml_soal; i++) { // Loop harus sampai jml_soal
        var idx = 'opsi_' + i;
        var idx2 = 'rg_' + i;
        var jawab = form[idx];
        var ragu = form[idx2];

        if (jawab !== undefined && jawab !== "") { 
            if (ragu === "Y") {
                hasil_jawaban += '<a id="btn_soal_' + (i) + '" class="btn btn-primary btn_soal btn-sm" onclick="return buka(' + (i) + ');">' + (i) + ". " + jawab + "</a>";
            } else {
                hasil_jawaban += '<a id="btn_soal_' + (i) + '" class="btn btn-success btn_soal btn-sm" onclick="return buka(' + (i) + ');">' + (i) + ". " + jawab + "</a>";
            }
        } else { // Belum dijawab
            if (ragu === "Y") { 
                 hasil_jawaban += '<a id="btn_soal_' + (i) + '" class="btn btn-primary btn_soal btn-sm" onclick="return buka(' + (i) + ');">' + (i) + ". -</a>";
            } else {
                 hasil_jawaban += '<a id="btn_soal_' + (i) + '" class="btn btn-default btn_soal btn-sm" onclick="return buka(' + (i) + ');">' + (i) + ". -</a>";
            }
        }
    }
    $("#tampil_jawaban").html('<div id="yes"></div>' + hasil_jawaban);
}

// Fungsi simpan (kirim jawaban ke server via AJAX)
function simpan() {
    simpan_sementara(); 
    var form = $("#ujian");

    $.ajax({
        type: "POST",
        url: base_url + "ujian/simpan_satu", // base_url harus sudah didefinisikan di _footer.php
        data: form.serialize(),
        dataType: 'json',
        success: function(data) {
            // console.log(data);
        },
        error: function(xhr, status, error) {
            console.error("AJAX Simpan Error:", status, error, xhr.responseText);
        }
    });
}

// Fungsi ketika waktu habis (dipanggil dari fungsi sisawaktu di _footer.php)
function waktuHabis() {
    Swal.fire({
        title: 'Waktu Habis!',
        text: 'Waktu ujian telah berakhir secara otomatis. Jawaban Anda telah disimpan.',
        icon: 'warning',
        confirmButtonText: 'OK'
    }).then(() => {
        // Redirect setelah pop-up ditutup
        // Pastikan id_tes sudah terdefinisi dari view PHP
        if (typeof id_tes !== 'undefined' && id_tes !== '') {
            window.location.href = base_url + 'ujian/list'; // Atau ke halaman hasil ujian
        } else {
            window.location.href = base_url + 'ujian'; // Redirect umum jika id_tes tidak ada
        }
    });
    // Jangan panggil selesai() di sini, karena waktuHabis() dipanggil oleh sisawaktu,
    // yang berarti ujian sudah berakhir, cukup arahkan ke halaman list/hasil
    // Jika Anda ingin tetap ada proses simpan_akhir(), panggil di dalam then() setelah user klik OK
    // simpan_akhir(); // Panggil simpan_akhir jika memang ingin submit ulang
}

// Fungsi untuk mengakhiri ujian (dengan konfirmasi)
function simpan_akhir() {
    // Panggil simpan() untuk menyimpan jawaban terakhir sebelum konfirmasi
    simpan();
    
    let belumDijawab = [];
    let raguDijawab = [];
    let totalSoal = parseInt($("#jml_soal").val());

    // Loop melalui semua soal untuk mengecek status jawaban dan ragu-ragu
    for (let i = 1; i <= totalSoal; i++) {
        let jawaban = $('input[name="opsi_' + i + '"]:checked').val();
        let ragu = $("#rg_" + i).val();

        if (!jawaban && ragu !== 'Y') {
            // Jika jawaban kosong dan tidak ragu-ragu
            belumDijawab.push(i);
        } else if (ragu === 'Y') {
            // Jika jawaban ditandai ragu-ragu
            raguDijawab.push(i);
        }
    }

    // Pilihan 1: Ada soal yang belum dijawab
    if (belumDijawab.length > 0) {
        let pesan = 'Ada ' + belumDijawab.length + ' soal yang belum Anda jawab. Apakah Anda yakin ingin mengakhiri ujian?';
        Swal.fire({
            title: "Perhatian!",
            html: pesan,
            icon: "warning",
            showCancelButton: true,
            confirmButtonText: "Ya, tetap kumpulkan",
            cancelButtonText: "Tidak, kembali mengerjakan"
        }).then((result) => {
            if (result.isConfirmed) {
                // Jika user tetap ingin mengumpulkan, jalankan proses submit
                prosesSimpanAkhir();
            }
        });
    } 
    // Pilihan 2: Semua soal sudah dijawab, tapi ada yang ragu-ragu
    else if (raguDijawab.length > 0) {
        let pesan = 'Terdapat <b>' + raguDijawab.length + '</b> soal yang masih Anda tandai ragu-ragu. Apakah Anda ingin tetap mengakhiri ujian?';
        Swal.fire({
            title: 'Masih Ada Jawaban yang Ragu!',
            html: pesan,
            icon: 'info',
            showCancelButton: true,
            confirmButtonText: 'Ya, tetap kumpulkan',
            cancelButtonText: 'Tidak, kembali mengerjakan'
        }).then((result) => {
            if (result.isConfirmed) {
                // Jika user tetap ingin mengumpulkan, jalankan proses submit
                prosesSimpanAkhir();
            }
        });
    }
    // Pilihan 3: Semua soal sudah dijawab dan tidak ada yang ragu-ragu
    else {
        Swal.fire({
            title: 'Apakah Anda yakin?',
            text: "Ujian akan diakhiri dan tidak bisa dikembalikan!",
            icon: 'question',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            confirmButtonText: 'Ya, Akhiri Ujian!'
        }).then((result) => {
            if (result.isConfirmed) {
                prosesSimpanAkhir();
            }
        });
    }
}

// Fungsi terpisah untuk memproses pengiriman jawaban akhir
function prosesSimpanAkhir() {
    // Pastikan ajaxcsrf() tersedia
    if (typeof ajaxcsrf === 'function') {
        ajaxcsrf();
    }
    
    // Pastikan id_tes terdefinisi
    if (typeof id_tes !== 'undefined' && id_tes !== '') {
        $.ajax({
            type: "POST",
            url: base_url + "ujian/simpan_akhir",
            data: { id: id_tes },
            dataType: 'json',
            success: function(r) {
                if (r.status) {
                    Swal.fire('Berhasil!', 'Ujian telah berakhir.', 'success').then(() => {
                        window.location.href = base_url + 'ujian/list';
                    });
                } else {
                    Swal.fire('Gagal!', 'Terjadi kesalahan saat mengakhiri ujian.', 'error');
                }
            },
            error: function(xhr, status, error) {
                console.error("AJAX Error (simpan_akhir):", status, error, xhr.responseText);
                Swal.fire('Error!', 'Terjadi kesalahan komunikasi dengan server.', 'error');
            }
        });
    } else {
        console.error("id_tes is not defined. Cannot submit final answers.");
        Swal.fire('Error!', 'ID Ujian tidak ditemukan. Tidak dapat mengakhiri ujian.', 'error');
    }
}
// Inisialisasi utama untuk halaman ujian
$(document).ready(function() {
    // Inisialisasi timer sisa waktu ujian (memanggil fungsi sisawaktu yang ada di _footer.php)
    var t = $('.sisawaktu');
    if (t.length) {
        sisawaktu(t.data('time')); 
    }

    // Inisialisasi tampilan soal pertama dan panel jawaban
    buka(1); 
    simpan_sementara();

    widget = $(".step");
    // Ambil total_widget dari hidden input #jml_soal
    if ($("#jml_soal").length) {
        total_widget = parseInt($("#jml_soal").val());
    } else {
        // Fallback jika #jml_soal tidak ada (misal, di halaman dev)
        total_widget = widget.length; 
        console.warn("Hidden input #jml_soal not found. Falling back to widget.length for total_widget.");
    }
    
    btnnext = $(".next");
    btnback = $(".back");
    btnsubmit = $(".submit"); // Ini adalah tombol "Selesai"

    // Sembunyikan semua step, tombol back, dan tombol selesai di awal
    $(".step, .back, .selesai").hide();
    $("#widget_1").show(); // Tampilkan soal pertama
    $(".next").show(); // Tampilkan tombol next di soal pertama
    // Fungsi cek_terakhir() di buka(1) sudah mengatur tampilan tombol back dan selesai
});