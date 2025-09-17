<?=form_open('trainer/save', array('id'=>'formtrainer'), array('method'=>'edit', 'id_trainer'=>$data->id_trainer));?>
<div class="box">
    <div class="box-header with-border">
        <h3 class="box-title">Form <?=$subjudul?></h3>
        <div class="box-tools pull-right">
            <a href="<?=base_url()?>trainer" class="btn btn-sm btn-flat btn-primary">
                <i class="fa fa-arrow-left"></i> Cancel
            </a>
        </div>
    </div>
    <div class="box-body">
        <div class="row">
            <div class="col-sm-4 col-sm-offset-4">
                <div class="form-group">
                    <label for="nip">NIP</label>
                    <input value="<?=$data->nip?>" autofocus="autofocus" onfocus="this.select()" type="number" id="nip" class="form-control" name="nip" placeholder="NIP">
                    <small class="help-block"></small>
                </div>
                <div class="form-group">
                    <label for="nama_trainer">Trainer Name</label>
                    <input value="<?=$data->nama_trainer?>" type="text" class="form-control" name="nama_trainer" placeholder="Trainer Name">
                    <small class="help-block"></small>
                </div>
                <div class="form-group">
                    <label for="email">Trainer Email</label>
                    <input value="<?=$data->email?>" type="text" class="form-control" name="email" placeholder="Trainer Email">
                    <small class="help-block"></small>
                </div>
                <div class="form-group">
                    <label for="course">Course</label>
                    <select name="course" id="course" class="form-control select2" style="width: 100%!important">
                        <option value="" disabled selected>Choose Course</option>
                        <?php foreach ($course as $row) : ?>
                            <option <?=$data->course_id===$row->id_course?"selected":""?> value="<?=$row->id_course?>"><?=$row->nama_course?></option>
                        <?php endforeach; ?>
                    </select>
                    <small class="help-block"></small>
                </div>
                <div class="form-group pull-right">
                    <button type="reset" class="btn btn-flat btn-danger">
                        <i class="fa fa-rotate-left"></i> Reset
                    </button>
                    <button type="submit" id="submit" class="btn btn-flat bg-green">
                        <i class="fa fa-pencil"></i> Update
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>
<?=form_close();?>

<script src="<?=base_url()?>assets/dist/js/app/master/trainer/edit.js"></script>