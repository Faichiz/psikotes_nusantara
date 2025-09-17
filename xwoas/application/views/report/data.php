<div class="box">
    <div class="box-header with-border">
        <h3 class="box-title"><?= $subjudul ?></h3>
        <div class="box-tools pull-right">
            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i>
            </button>
        </div>
    </div>
    <div class="box-body">
        <div class="mt-2 mb-3">
        <a href="<?= base_url('report/add') ?>" class="btn btn-sm btn-flat bg-blue"><i class="fa fa-plus"></i>Add</a>
            <button type="button" onclick="reload_ajax()" class="btn btn-sm bg-maroon btn-flat btn-default"><i class="fa fa-refresh"></i> Reload</button>
        </div>
        <div class="table-responsive">
            <table id="report" class="table table-striped table-bordered table-hover">
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Karyawan</th>
                        <th>ID</th>
                        <th>Jabatan</th>
                        <th>Placement</th>
                        <th>Sales Manager</th>
                        <th>Final Score</th>
                        <th>Final Grade</th>
                    </tr>
                </thead>
                <!-- <tfoot>
                    <tr>
                        <th>No</th>
                        <th>Karyawan</th>
                        <th>ID</th>
                        <th>Jabatan</th>
                        <th>Placement</th>
                        <th>Sales Manager</th>
                        <th>Final Score</th>
                        <th>Final Grade</th>
                    </tr>
                </tfoot> -->
            </table>
        </div>
    </div>
</div>

<script src="<?= base_url() ?>assets/dist/js/app/report/data.js"></script>