<div class="box">
    <div class="box-header with-border">
        <h3 class="box-title">Form <?=$judul?></h3>
        <div class="box-tools pull-right">
            <a href="<?=base_url()?>branchtrainer" class="btn btn-primary btn-flat btn-sm">
                <i class="fa fa-arrow-left"></i> Cancel
            </a>
        </div>
    </div>
    <div class="box-body">
        <div class="row">
            <div class="col-sm-4">
                <div class="alert bg-purple">
                    <h4><i class="fa fa-info-circle"></i> Information</h4>
                    If the Trainer column is empty, here are the possible causes:
                    <br><br>
                    <ol class="pl-4">
                        <li>You have not added a Trainer master data (empty Trainer master/no data at all).</li>
                        <li>Trainers have been added, so you don't need to add more. You only need to edit the Trainer's class data.</li>
                    </ol>
                </div>
            </div>
            <div class="col-sm-4">
                <?=form_open('branchtrainer/save', array('id'=>'branchtrainer'), array('method'=>'add'))?>
                <div class="form-group">
                    <label>Trainer</label>
                    <select name="trainer_id" class="form-control select2" style="width: 100%!important">
                        <option value="" disabled selected></option>
                        <?php foreach ($trainer as $d) : ?>
                            <option value="<?=$d->id_trainer?>"><?=$d->nama_trainer?></option>
                        <?php endforeach; ?>
                    </select>
                    <small class="help-block text-right"></small>
                </div>
                <div class="form-group">
                    <label>Branch</label>
                    <select id="branch" multiple="multiple" name="branch_id[]" class="form-control select2" style="width: 100%!important">
                        <?php foreach ($branch as $k) : ?>
                            <option value="<?=$k->id_branch?>"><?=$k->nama_branch?> - <?=$k->nama_departemen?></option>
                        <?php endforeach; ?>
                    </select>
                    <small class="help-block text-right"></small>
                </div>
                <div class="form-group pull-right">
                    <button type="reset" class="btn btn-flat btn-default">
                        <i class="fa fa-rotate-left"></i> Reset
                    </button>
                    <button id="submit" type="submit" class="btn btn-flat bg-purple">
                        <i class="fa fa-save"></i> Save
                    </button>
                </div>
                <?=form_close()?>
            </div>
        </div>
    </div>
</div>

<script src="<?=base_url()?>assets/dist/js/app/relasi/branchtrainer/add.js"></script>