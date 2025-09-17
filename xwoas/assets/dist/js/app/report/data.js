var table;

$(document).ready(function() {
    ajaxcsrf();

    table = $("#report").DataTable({
        initComplete: function() {
            var api = this.api();
            $("#report_filter input")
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
            url: base_url + "report/data",
            type: "POST"
                //data: csrf
        },
        columns: [{
                data: "id",
                orderable: false,
                searchable: false
            },
            { data: "nama" },
            { data: "nip" },
            { data: "jabatan" },
            { data: "placement" },
            { data: "sales_manager" },
            { data: "final_score" },
            { data: "final_grade" }
        ],
        order: [
            [1, "asc"]
        ],
        rowId: function(a) {
            return a;
        },
        rowCallback: function(row, data, iDisplayIndex) {
            var info = this.fnPagingInfo();
            var page = info.iPage;
            var length = info.iLength;
            var index = page * length + (iDisplayIndex + 1);
            $("td:eq(0)", row).html(index);
        },
    });
});