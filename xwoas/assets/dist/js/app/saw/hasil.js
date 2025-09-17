var table;

$(document).ready(function() {
  ajaxcsrf();

  table = $("#saw").DataTable({
    initComplete: function() {
      var api = this.api();
      $("#saw_filter input")
        .off(".DT")
        .on("keyup.DT", function(e) {
          api.search(this.value).draw();
        });
    },
    oLanguage: {
      sProcessing: "loading..."
    },
    processing: true,
    serverSide: true,
    ajax: {
      url: base_url + "saw/data",
      type: "POST"
    },
    columns: [
      {
        data: "id_ujian",
        orderable: false,
        searchable: false
      },
      { data: "nama_ujian" },
      { data: "nama_matkul" },
      { data: "nama_dosen" },
      { data: "tgl_mulai" },
      {
        data: "bulk_select",
        orderable: false,
        searchable: false
      }
    ],
    order: [[1, "asc"]],
    rowId: function(a) {
      return a;
    },
    rowCallback: function(row, data, iDisplayIndex) {
      var info = this.fnPagingInfo();
      var page = info.iPage;
      var length = info.iLength;
      var index = page * length + (iDisplayIndex + 1);
      $("td:eq(0)", row).html(index);
    }
  });
});

table
  .buttons()
  .container()
  .appendTo("#saw_wrapper .col-md-6:eq(0)");
