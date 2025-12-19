<?php 

$D1 = $_POST['D1'];
$R1 = $_POST['R1'];
$R2 = $_POST['R2'];

$s=0;
if(isset($_POST['C1'])){
    $s = $s + (int)$_POST['C1'];
}
if(isset($_POST['C2'])){
    $s = $s + (int)$_POST['C2'];
}
if(isset($_POST['C3'])){
    $s = $s + (int)$_POST['C3'];
}


$ndt = date("y-m-d");
$cnx = mysqli_connect("localhost","root","","bd2");

// $req1 : hotel selectionne a deja une evaluation a la date actuelle
$req1 = "SELECT * from evaluation where idhotel='$D1' and dateeval='$ndt'";
$res1 = mysqli_query($cnx , $req1);
if (mysqli_num_rows($res1)>0){
    die("hotel selectionne a deja une evaluation a la date actuelle");
}


// $req2 : insert into evaluation
$req2 = "INSERT into evaluation values('$ndt','$D1','$R1','$R2','$s')";
$res2 = mysqli_query($cnx , $req2);
if (mysqli_affected_rows($cnx)){
    echo("evaluation enregistre avec succes");
}

echo("<table border='1'>
    <tr>
        <th>N°</th>
        <th>Hotel</th>
        <th>accueil</th>
        <th>restauration</th>
        <th>extra</th>
    </tr>");

$req3 = "SELECT nomhotel , avg(noteaccueil) , avg(noterest), avg(noteextra) from evaluation E, hotel H where 
(E.idhotel=H.idhotel) group by nomhotel ";
$res3 = mysqli_query($cnx , $req3);
$i=0;
while($t = mysqli_fetch_row($res3)){
    echo("
    <tr>
        <td>$i</td>
        <td>$t[0]</td>
        <td>$t[1]</td>
        <td>$t[2]</td>
        <td>$t[3]</td>
    </tr>
");
$i = $i+1;
}



echo("</table>");

?>