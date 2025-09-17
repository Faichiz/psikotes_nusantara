<div class="callout callout-info">
    <h4>Assessment Rules!</h4>
    <p>Do it by yourself</p>
</div>
<div class="box box-primary">
    <div class="box-header with-border">
        <h3 class="box-title">Confirm Data</h3>
    </div>
    <div class="box-body">
        <span id="id_assessment" data-key="<?=$encrypted_id?>"></span>
        <div class="row">
            <div class="col-sm-6">
                <table class="table table-bordered">
                    <tr>
                        <th>Name</th>
                        <td><?=$mhs->nama?></td>
                    </tr>
                    <tr>
                        <th>Trainer</th>
                        <td><?=$assessment->nama_trainer?></td>
                    </tr>
                    <tr>
                        <th>Branch/Departmen</th>
                        <td><?=$mhs->nama_branch?> / <?=$mhs->nama_departemen?></td>
                    </tr>
                    <tr>
                        <th>Assessment Name</th>
                        <td><?=$assessment->nama_assessment?></td>
                    </tr>
                    <tr>
                        <th>Number of Questions</th>
                        <td><?=$assessment->jumlah_soal?></td>
                    </tr>
                    <tr>
                        <th>Time</th>
                        <td><?=$assessment->waktu?> Minute</td>
                    </tr>
                    <tr>
                        <th>Late</th>
                        <td>
                            <?=date('d M Y', strtotime($assessment->terlambat))?> 
                            <?=date('h:i A', strtotime($assessment->terlambat))?>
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
                            The time to take the assessment is when the "START" button is green.
                            </p>
                        </div>
                        
                        <button id="btncek" data-id="<?=$assessment->id_assessment?>" class="btn btn-success btn-lg mb-4">
                            <i class="fa fa-pencil"></i> Start
                        </button>
                        </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="<?=base_url()?>assets/dist/js/app/assessment/token.js"></script>