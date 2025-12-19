function alea(a,b){
    return Math.round(Math.random()*(b-a))+a
}

function GenererCaptcha(){
    alph = "AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz"
    ch=""
    for(i=0 ; i<5; i++){
        ch = ch + alph[alea(0,alph.length-1)]
    }
    document.getElementById('T1').value=ch
}


function nbmaj(ch){
    s = 0
    for(i=0 ; i<ch.length; i++){
        if((ch[i]>="A" && ch[i]<="Z")){
            s = s+1
        }
    }
    return s
}

function Verif(){
    ho = document.getElementById('D1').selectedIndex
    r1 = document.getElementsByName('R1')
    r2 = document.getElementsByName('R2')

    cap = document.getElementById('T1').value
    rep = document.getElementById('T2').value


    if((ho == 0)){
        alert("selction obligatoire")
        return false
    }
    if(!(r1[0].checked ||r1[1].checked ||r1[2].checked)){
        alert("accueil radio")
        return false
    }
    if(!(r2[0].checked ||r2[1].checked ||r2[2].checked)){
        alert("restauration radio")
        return false
    }

    if(!(rep == String(nbmaj(cap)))){
        alert("reponse erreur")
        return false
    }


    
}