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
            <div class="col-sm-4 col-sm-offset-4">
                <?=form_open('branchtrainer/save', array('id'=>'branchtrainer'), array('method'=>'edit', 'trainer_id'=>$id_trainer))?>
                <div class="form-group">
                    <label>Trainer</label>
                    <input type="text" readonly="readonly" value="<?=$trainer->nama_trainer?>" class="form-control">
                    <small class="help-block text-right"></small>
                </div>
                <div class="form-group">
                    <label>Branch</label>
                    <select id="branch" multiple="multiple" name="branch_id[]" class="form-control select2" style="width: 100%!important">
                        <?php 
                        $sk = [];
                        foreach ($branch as $key => $val) {
                            $sk[] = $val->id_branch;
                        }
                        foreach ($all_branch as $m) : ?>
                            <option <?=in_array($m->id_branch, $sk) ? "selected" : "" ?> value="<?=$m->id_branch?>"><?=$m->nama_branch?> - <?=$m->nama_departemen?></option>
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

<script src="<?=base_url()?>assets/dist/js/app/relasi/branchtrainer/edit.js"></script>