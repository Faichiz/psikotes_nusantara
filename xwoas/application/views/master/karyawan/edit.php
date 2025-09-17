<div class="box">
    <div class="box-header with-border">
        <h3 class="box-title">Form <?=$judul?></h3>
        <div class="box-tools pull-right">
            <a href="<?=base_url('karyawan')?>" class="btn btn-sm btn-flat btn-primary">
                <i class="fa fa-arrow-left"></i> Cancel
            </a>
        </div>
    </div>
    <div class="box-body">
        <div class="row">
            <div class="col-sm-4 col-sm-offset-4">
                <?=form_open('karyawan/save', array('id'=>'karyawan'), array('method'=>'edit', 'id_karyawan'=>$karyawan->id_karyawan))?>
                    <div class="form-group">
                        <label for="nip">NIP</label>
                        <input value="<?=$karyawan->nip?>" autofocus="autofocus" onfocus="this.select()" placeholder="NIP" type="text" name="nip" class="form-control">
                        <small class="help-block"></small>
                    </div>
                    <div class="form-group">
                        <label for="nama">Name</label>
                        <input value="<?=$karyawan->nama?>" placeholder="Nama" type="text" name="nama" class="form-control">
                        <small class="help-block"></small>
                    </div>
                    <div class="form-group">
                        <label for="email">Email</label>
                        <input value="<?=$karyawan->email?>" placeholder="Email" type="email" name="email" class="form-control">
                        <small class="help-block"></small>
                    </div>
                    <div class="form-group">
                        <label for="jenis_kelamin">Gender</label>
                        <select name="jenis_kelamin" class="form-control select2">
                            <option value="">-- Choose --</option>
                            <option <?=$karyawan->jenis_kelamin === "M" ? "selected" : "" ?> value="M">Male</option>
                            <option <?=$karyawan->jenis_kelamin === "F" ? "selected" : "" ?> value="F">Female</option>
                        </select>
                        <small class="help-block"></small>
                    </div>
                    <div class="form-group">
                        <label for="departemen">Department</label>
                        <select id="departemen" name="departemen" class="form-control select2">
                            <option value="" disabled selected>-- Choose --</option>
                            <?php foreach ($departemen as $j) : ?>
                            <option <?=$karyawan->id_departemen === $j->id_departemen ? "selected" : "" ?> value="<?=$j->id_departemen?>">
                                <?=$j->nama_departemen?>
                            </option>
                            <?php endforeach ?>
                        </select>
                        <small class="help-block"></small>
                    </div>
                    <div class="form-group">
                        <label for="branch">Branch</label>
                        <select id="branch" name="branch" class="form-control select2">
                            <?php foreach ($branch as $k) : ?>
                            <option <?=$karyawan->id_branch === $k->id_branch ? "selected" : "" ?> value="<?=$k->id_branch?>">
                                <?=$k->nama_branch?>
                            </option>
                            <?php endforeach ?>
                        </select>
                        <small class="help-block"></small>
                    </div>
                    <div class="form-group pull-right">
                        <button type="reset" class="btn btn-flat btn-danger"><i class="fa fa-rotate-left"></i> Reset</button>
                        <button type="submit" id="submit" class="btn btn-flat bg-green"><i class="fa fa-save"></i> Save</button>
                    </div>
                <?=form_close()?>
            </div>
        </div>
    </div>
</div>

<script src="<?=base_url()?>assets/dist/js/app/master/karyawan/edit.js"></script>