<div class="box">
    <div class="box-header with-border">
        <h3 class="box-title">Form <?=$judul?></h3>
        <div class="box-tools pull-right">
            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i>
            </button>
        </div>
    </div>
    <div class="box-body">
        <div class="row">
            <div class="col-sm-offset-3 col-sm-6">
                <div class="my-2">
                    <div class="form-horizontal form-inline">
                        <a href="<?=base_url()?>hasilujian" class="btn btn-default btn-xs">
                            <i class="fa fa-arrow-left"></i> Cancel
                        </a>
                        <div class="pull-right">
                        </div>
                    </div>
                </div>
                <?=form_open('Saw/hitungSawDetail', array('id'=>'ujian'), array('mode'=>'count'))?>
                <table id="form-table" class="table text-center table-condensed">
                    <thead>
                        <tr>
                            <th>No</th>
                            <th>Bobot</th>
                            <th>Psikotes</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php for ($i=1; $i <= $kriteria; $i++) : ?> 
                            <tr>
                                <td><?=$i?></td>
                                <td>
                                    <div class="form-group">
                                        <input autofocus="autofocus" onfocus="this.select()" required="required" autocomplete="off" type="text" name="bobot[<?=$i?>]" class="form-control-sm">
                                        <span class="d-none">DON'T DELETE THIS</span>
                                        <small class="help-block text-right"></small>
                                    </div>
                                </td>
                                <td width="200">
                                    <div class="form-group">
                                        <select required="required" name="ujian_id[<?=$i?>]" class="form-control input select2" style="width: 100%!important">
                                            <option value="" disabled selected>-- Choose --</option>
                                            <?php foreach ($Psikotes as $j) : ?>
                                                <option value="<?=$j->id_ujian?>"><?=$j->nama_ujian?></option>
                                            <?php endforeach; ?>
                                        </select>
                                        <small class="help-block text-right"></small>
                                    </div>
                                </td>
                            </tr>
                        <?php endfor; ?>
                    </tbody>
                </table>
                <button id="submit" type="submit" class="mb-4 btn btn-block btn-flat bg-purple">
                    <i class="fa fa-balance-scale"></i> Generate Status
                </button>
                <?=form_close()?>
            </div>
        </div>
    </div>
</div>