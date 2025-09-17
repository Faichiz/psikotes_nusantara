function load_departemen() {
    $('#departemen').find('option').not(':first').remove();

    $.getJSON(base_url+'departemen/load_departemen', function (data) {
        var option = [];
        for (let i = 0; i < data.length; i++) {
            option.push({
                id: data[i].id_departemen,
                text: data[i].nama_departemen
            });
        }
        $('#departemen').select2({
            data: option
        })
    });
}

function load_branch(id) {
    $('#branch').find('option').not(':first').remove();

    $.getJSON(base_url+'branch/branch_by_departemen/' + id, function (data) {
        var option = [];
        for (let i = 0; i < data.length; i++) {
            option.push({
                id: data[i].id_branch,
                text: data[i].nama_branch
            });
        }
        $('#branch').select2({
            data: option
        });
    });
}

$(document).ready(function () {

    ajaxcsrf();

    // Load Departemen
    load_departemen();

    // Load Branch By Departemen
    $('#departemen').on('change', function () {
        load_branch($(this).val());
    });

    $('form#karyawan input, form#karyawan select').on('change', function () {
        $(this).closest('.form-group').removeClass('has-error has-success');
        $(this).nextAll('.help-block').eq(0).text('');
    });

    $('[name="jenis_kelamin"]').on('change', function () {
        $(this).parent().nextAll('.help-block').eq(0).text('');
    });

    $('form#karyawan').on('submit', function (e) {
        e.preventDefault();
        e.stopImmediatePropagation();

        var btn = $('#submit');
        btn.attr('disabled', 'disabled').text('Wait...');

        $.ajax({
            url: $(this).attr('action'),
            data: $(this).serialize(),
            type: 'POST',
            success: function (data) {
                btn.removeAttr('disabled').text('Save');
                if (data.status) {
                    Swal({
                        "title": "Success",
                        "text": "Data Saved Successfully",
                        "type": "success"
                    }).then((result) => {
                        if (result.value) {
                            window.location.href = base_url+'karyawan';
                        }
                    });
                } else {
                    console.log(data.errors);
                    $.each(data.errors, function (key, value) {
                        $('[name="' + key + '"]').nextAll('.help-block').eq(0).text(value);
                        $('[name="' + key + '"]').closest('.form-group').addClass('has-error');
                        if (value == '') {
                            $('[name="' + key + '"]').nextAll('.help-block').eq(0).text('');
                            $('[name="' + key + '"]').closest('.form-group').removeClass('has-error').addClass('has-success');
                        }
                    });
                }
            }
        });
    });
});