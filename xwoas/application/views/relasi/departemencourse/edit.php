<div class="box box-primary">
    <div class="box-header with-border">
        <h3 class="box-title">Form <?=$judul?></h3>
        <div class="box-tools pull-right">
            <a href="<?=base_url()?>departemencourse" class="btn btn-primary btn-flat btn-sm">
                <i class="fa fa-arrow-left"></i> Cancel
            </a>
        </div>
    </div>
    <div class="box-body">
        <div class="row">
            <div class="col-sm-4 col-sm-offset-4">
                    <?=form_open('departemencourse/save', array('id'=>'departemencourse'), array('method'=>'edit', 'course_id'=>$id_course))?>
                <div class="form-group">
                    <label>Course</label>
                    <input type="text" readonly="readonly" value="<?=$course->nama_course?>" class="form-control">
                    <small class="help-block text-right"></small>
                </div>
                <div class="form-group">
                    <label>Departmen</label>
                    <select id="departemen" multiple="multiple" name="departemen_id[]" class="form-control select2" style="width: 100%!important">
                        <?php 
                        $sj = [];
                        foreach ($departemen as $key => $val) {
                            $sj[] = $val->id_departemen;
                        }
                        foreach ($all_departemen as $m) : ?>
                            <option <?=in_array($m->id_departemen, $sj) ? "selected" : "" ?> value="<?=$m->id_departemen?>"><?=$m->nama_departemen?></option>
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

<script src="<?=base_url()?>assets/dist/js/app/relasi/departemencourse/edit.js"></script>