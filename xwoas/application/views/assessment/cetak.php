<?php 
// Extend the TCPDF class to create custom Header and Footer
class MYPDF extends TCPDF {
    
    public function Header() {
        $image_file = K_PATH_IMAGES.'nusantara-logo.jpg';
        $this->Image($image_file, 10, 10, 15, '', 'JPG', '', 'T', false, 300, '', false, false, 0, false, false, false);
        $this->SetFont('helvetica', 'B', 18);
        $this->SetY(13);
        $this->Cell(0, 15, 'Assessment Result', 0, false, 'C', 0, '', 0, false, 'M', 'M');
    }

    public function Footer() {
        $this->SetY(-15);
        $this->SetFont('helvetica', 'I', 8);
        $this->Cell(0, 10, 'Page '.$this->getAliasNumPage().'/'.$this->getAliasNbPages(), 0, false, 'R', 0, '', 0, false, 'T', 'M');
    }
}

// create new PDF document
$pdf = new MYPDF(PDF_PAGE_ORIENTATION, PDF_UNIT, PDF_PAGE_FORMAT, true, 'UTF-8', false);

// set document information
$pdf->SetCreator(PDF_CREATOR);
$pdf->SetAuthor('Nicola Asuni');
$pdf->SetTitle('Assessment Results');

// set default header data
$pdf->SetHeaderData(PDF_HEADER_LOGO, PDF_HEADER_LOGO_WIDTH, PDF_HEADER_TITLE, PDF_HEADER_STRING);

// set header and footer fonts
$pdf->setHeaderFont(Array(PDF_FONT_NAME_MAIN, '', PDF_FONT_SIZE_MAIN));
$pdf->setFooterFont(Array(PDF_FONT_NAME_DATA, '', PDF_FONT_SIZE_DATA));

// set default monospaced font
$pdf->SetDefaultMonospacedFont(PDF_FONT_MONOSPACED);

// set margins
$pdf->SetMargins(PDF_MARGIN_LEFT, PDF_MARGIN_TOP, PDF_MARGIN_RIGHT);
$pdf->SetHeaderMargin(PDF_MARGIN_HEADER);
$pdf->SetFooterMargin(PDF_MARGIN_FOOTER);

// set auto page breaks
$pdf->SetAutoPageBreak(TRUE, PDF_MARGIN_BOTTOM);

// set image scale factor
$pdf->setImageScale(PDF_IMAGE_SCALE_RATIO);

// set some language-dependent strings (optional)
if (@file_exists(dirname(__FILE__).'/lang/eng.php')) {
    require_once(dirname(__FILE__).'/lang/eng.php');
    $pdf->setLanguageArray($l);
}

// ---------------------------------------------------------

// set font
$pdf->SetFont('helvetica', '', 10);

// add a page
$pdf->AddPage();

// create some HTML content
$html = <<<EOD
<p>
Berikut adalah hasil dari Assessment yang sudah anda kerjakan</br>
Semua informasi yang berkaitan dengan Assessment diberitahukan di bawah
</p>
<h2>Data Peserta</h2>
<table id="data-peserta">
    <tr>
        <th>NIP</th>
        <td>{$mhs->nip}</td>
    </tr>
    <tr>
        <th>Nama</th>
        <td>{$mhs->nama}</td>
    </tr>
    <tr>
        <th>Branch</th>
        <td>{$mhs->nama_branch}</td>
    </tr>
    <tr>
        <th>Departemen</th>
        <td>{$mhs->nama_departemen}</td>
    </tr>
</table>
<h2>Assessment yang dikerjakan</h2>
<table id="data-hasil">
    <tr>
        <th>Course</th>
        <td>{$assessment->nama_course}</td>
    </tr>
    <tr>
        <th>Nama Assessment</th>
        <td>{$assessment->nama_assessment}</td>
    </tr>
    <tr>
        <th>Total Soal</th>
        <td>{$assessment->jumlah_soal}</td>
    </tr>
</table>
<h2>Hasil Assessment</h2>
<table>
    <tr>
        <th>Correct Answer</th>
        <td>{$hasil->jml_benar}</td>
    </tr>
    <tr>
        <th>Score</th>
        <td>{$hasil->nilai}</td>
    </tr>
</table> <br>
<p>Demikian hasil ini disampaikan
</p>
<p style="text-align: right;">Best Regards </p><br>
<p style="text-align: right;">Trainer {$assessment->nama_course} 
<br><br><br>
{$assessment->nama_trainer}
</p>
EOD;
// output the HTML content
$pdf->writeHTML($html, true, 0, true, 0);
// reset pointer to the last page
$pdf->lastPage();
// ---------------------------------------------------------

//Close and output PDF document
$pdf->Output($assessment->nama_assessment.'_'.$mhs->nip.'.pdf', 'I');
