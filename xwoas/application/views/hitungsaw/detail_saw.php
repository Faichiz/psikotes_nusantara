<div class="box">
    <div class="box-header with-border">
        <h3 class="box-title"><?=$subjudul?></h3>
        <div class="box-tools pull-right">
            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i>
            </button>
        </div>
    </div>
    <div class="box-body">
        <div class="row">
            <div class="col-sm-12 mb-4">
                <a href="<?=base_url()?>hasilujian" class="btn btn-flat btn-sm btn-primary"><i class="fa fa-arrow-left"></i> Back</a>
                <div class="pull-right">
                    <a target="_blank" href="cetakPDF" class="btn bg-maroon btn-flat btn-sm">
                        <i class="fa fa-download"></i> Download/Print
                    </a>
                </div>
            </div>
            <div class="col-sm-6">
        </div>
    </div>

    <div class="card bg-success text-center">
  <div class="card-header text-success">
BERHAK PROMOSI
  </div>
  <div class="card-body text-primary">
    <h5 class="card-title"><?= $mahasiswa_tertinggi->nama ?></h5>
    <p class="card-text">dengan nilai <?= $nilai_tertinggi ?></p>
  </div>
  <div class="card-footer text-muted border-success">
  </div>
</div>

<div class="table-responsive px-4 pb-3" style="border: 0">
    <table id="detail_hasil" class="w-100 table table-striped table-bordered table-hover">
        <thead>
            <tr>
                <th>#</th>
                <th>Name</th>
                <th>ID</th>
                <th>Preference</th> <!-- Kolom baru untuk menampilkan nilai preferensi -->
            </tr>        
        </thead>
        <tbody>
            <?php foreach ($mahasiswa as $index => $m): ?>
                <tr>
                    <td><?= $index + 1 ?></td>
                    <td><?= $m->nama ?></td>
                    <td><?= $m->nim ?></td>
                    <td><?= isset($nilai_preferensi[$m->id_mahasiswa]) ? $nilai_preferensi[$m->id_mahasiswa] : 'N/A' ?></td>
                </tr>
            <?php endforeach; ?>
        </tbody>
    </table>
</div>
</div>