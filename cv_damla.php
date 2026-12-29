<?php
$conn = new mysqli("127.0.0.1","root","damlanur1","damla_cv");
$conn->set_charset("utf8mb4");
?>



<!DOCTYPE html>
<html>
<head>

	<meta charset="UTF-8">
	<title>CV</title>
	<style>
		body { 
			font-family: Calibri, Arial, sans-serif;
			background-color: #e6e6e6;
			margin: 30px;
			color: #222222;
		}
		.sayfa {
            background-color: white;
            width: 720px;
			margin: auto;
            padding: 35px;
            border: 1px solid #cccccc;
		}
		.ust-tablo {
			background-color: #323B4C;
			color: white;
			width: 100%;
		}
		.isim-baslik {
			margin-top: 0px;
			margin-bottom: 10px;
			font-size: 24px;
			letter-spacing: 1px;
		}
		.bilgi-satiri {
			margin: 4px 0px;
			font-size: 14px;
		}
		h2 {
			color: #323B4C;
			border-bottom: 2px solid #323B4C;
			padding-bottom: 5px;
			margin-top: 25px;
			font-size: 18px;
			text-transform: uppercase;
		}
		ul {
			line-height: 1.8;
		}
		img {
			width: 125px;
			height: 125px;
			border: 2px solid white;
			border-radius: 6px;
		}
    </style>
</head>

<body>

<div class="sayfa">
<?php
$SQL="SELECT * FROM users WHERE id=1";
$result = $conn->query($SQL);
$row = $result->fetch_object();
?> 


	<table class="ust-tablo" border="0" cellpadding="20">
        <tr>
            <td width="130">
                <img src="<?php echo $row->resim_link; ?>" alt="Profil Resmi">
            </td>
            <td>
				<h1 class="isim-baslik">
					<?php echo $row->ad . " " . $row->soyad; ?>
				</h1>
				
                <p class="bilgi-satiri"><b>Şehir:</b> <?php echo $row->sehir; ?>
				
				</p>
				
				<p class="bilgi-satiri"><b>Telefon:</b> <?php echo $row->telefon; ?>
				
				</p>
				
                <p class="bilgi-satiri"><b>E-mail:</b> <?php echo $row->email; ?>
				
				</p>
				
            </td>
        </tr>
    </table>
	
	

    <h2>Eğitim</h2>
    <ul id="egitimListesi">
		<?php
			$SQL="SELECT * FROM egitim WHERE user_id=1";
			$result = $conn->query($SQL);
			while ($row = $result->fetch_object()) {
				echo "<li><b>" . $row->okul . "</b> -" . $row->bolum . " (" . $row->baslangıc_yıl . "-" .  $row->bitis_yıl . "" . ")</li>";
			}
		?>
    </ul>
	
	<h2>İş Tecrübesi</h2>
    <ul id="tecrubeListesi">
        <?php
			$SQL = "SELECT * FROM tecrube WHERE user_id=1";
			$result = $conn->query($SQL);
			while ($row = $result->fetch_object()) {
				echo "<li><b>" . $row->firma . "</b> - " . $row->rol . " (" . $row->baslama_tarihi . " / " . $row->bitis_tarihi . ")</li>";
			}
		?>
    </ul>
	
	
	<h2>Hobiler</h2>
    <ul id="hobiListesi">
        <?php
			$SQL="SELECT * FROM hobiler WHERE user_id=1";
			$result= $conn->query($SQL);
			while( $row = $result->fetch_object() ) {
				echo "<li>" . $row->ad . "</li>";
			}
		?>
    </ul>
	
	
	<h2>Bilgisayar Bilgisi</h2>
    <ul id="bilgisayarListesi">
		<?php
			$SQL="SELECT * FROM bilgisayar_bilgisi WHERE user_id=1";
			$result=$conn->query($SQL);
			while ($row = $result->fetch_object() ) {
				echo "<li><b>" . $row->ad . "</b> (" . $row->seviye . ")</li>";
			}
		?>
    </ul>

</div>

</body>
</html>



