<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description courant="" texte=""/>
    <extension extnom="inactif"/>
    <fonction fctcode="" fctetat="inactif"/>
    <F2 F2para="" F2lignes="" F2defaut="" F2etat="inactif"/>
    <repere repetat="inactif" repcode="-10#10#-10#10#2#2"/>
    <param arrondiAuto="vrai" totalAffichages="1000" epaisseurLigne="2" maxBoucle="500000" epaisseurPoint="2" nbDecimales="8" totalBoucles="5000000"/>
    <item code="200#declarationfonctions" algoitem="FONCTIONS_UTILISEES"/>
    <item code="100#declarationsvariables" algoitem="VARIABLES">
        <item code="1#NOMBRE#n" algoitem="n EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#i" algoitem="i EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#somme" algoitem="somme EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#moyenne" algoitem="moyenne EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#max" algoitem="max EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#min" algoitem="min EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#post_max" algoitem="post_max EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#post_min" algoitem="post_min EST_DU_TYPE NOMBRE"/>
        <item code="1#LISTE#serie" algoitem="serie EST_DU_TYPE LISTE"/>
        <item code="1#NOMBRE#j" algoitem="j EST_DU_TYPE NOMBRE"/>
        <item code="1#LISTE#croit" algoitem="croit EST_DU_TYPE LISTE"/>
        <item code="1#LISTE#decroit" algoitem="decroit EST_DU_TYPE LISTE"/>
        <item code="1#NOMBRE#petit" algoitem="petit EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#grand" algoitem="grand EST_DU_TYPE NOMBRE"/>
    </item>
    <item code="101#debutalgo" algoitem="DEBUT_ALGORITHME">
        <item code="4#Entrer le nombre de termes#1" algoitem="AFFICHER &quot;Entrer le nombre de termes&quot;"/>
        <item code="103#commentaire" algoitem=""/>
        <item code="2#n#pasliste" algoitem="LIRE n"/>
        <item code="4#Entrer la valeur de chaque terme#1" algoitem="AFFICHER &quot;Entrer la valeur de chaque terme&quot;"/>
        <item code="5#somme#0#pasliste" algoitem="somme PREND_LA_VALEUR 0"/>
        <item code="12#i#0#n-1" algoitem="POUR i ALLANT_DE 0 A n-1">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="2#serie#i" algoitem="LIRE serie[i]"/>
            <item code="5#somme#somme + serie[i]#pasliste" algoitem="somme PREND_LA_VALEUR somme + serie[i]"/>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="4#La somme de tous ces termes est  #0" algoitem="AFFICHER &quot;La somme de tous ces termes est  &quot;"/>
        <item code="3#somme#1#pasliste" algoitem="AFFICHER somme"/>
        <item code="5#moyenne#somme/n#pasliste" algoitem="moyenne PREND_LA_VALEUR somme/n"/>
        <item code="4#La moyenne de tous ces termes est donc  #0" algoitem="AFFICHER &quot;La moyenne de tous ces termes est donc  &quot;"/>
        <item code="3#moyenne#1#pasliste" algoitem="AFFICHER moyenne"/>
        <item code="5#max#serie[0]#pasliste" algoitem="max PREND_LA_VALEUR serie[0]"/>
        <item code="5#min#serie[0]#pasliste" algoitem="min PREND_LA_VALEUR serie[0]"/>
        <item code="12#i#0#n-2" algoitem="POUR i ALLANT_DE 0 A n-2">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="6#serie[i]&lt;serie[i+1]" algoitem="SI (serie[i]&lt;serie[i+1]) ALORS">
                <item code="7#debutsi" algoitem="DEBUT_SI"/>
                <item code="6#serie[i]&lt;min" algoitem="SI (serie[i]&lt;min) ALORS">
                    <item code="7#debutsi" algoitem="DEBUT_SI"/>
                    <item code="5#min#serie[i]#pasliste" algoitem="min PREND_LA_VALEUR serie[i]"/>
                    <item code="8#finsi" algoitem="FIN_SI"/>
                </item>
                <item code="6#max&lt;serie[i+1]" algoitem="SI (max&lt;serie[i+1]) ALORS">
                    <item code="7#debutsi" algoitem="DEBUT_SI"/>
                    <item code="5#max#serie[i+1]#pasliste" algoitem="max PREND_LA_VALEUR serie[i+1]"/>
                    <item code="8#finsi" algoitem="FIN_SI"/>
                </item>
                <item code="8#finsi" algoitem="FIN_SI"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="4#Le maximum de tous ces termes est #0" algoitem="AFFICHER &quot;Le maximum de tous ces termes est &quot;"/>
        <item code="3#max#1#pasliste" algoitem="AFFICHER max"/>
        <item code="4#Le minimum de tous ces termes est #0" algoitem="AFFICHER &quot;Le minimum de tous ces termes est &quot;"/>
        <item code="3#min#1#pasliste" algoitem="AFFICHER min"/>
        <item code="4#De départ à 0,#1" algoitem="AFFICHER &quot;De départ à 0,&quot;"/>
        <item code="4#Ce maximum a pour position:#1" algoitem="AFFICHER &quot;Ce maximum a pour position:&quot;"/>
        <item code="12#i#0#n-1" algoitem="POUR i ALLANT_DE 0 A n-1">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="6#serie[i]==max" algoitem="SI (serie[i]==max) ALORS">
                <item code="7#debutsi" algoitem="DEBUT_SI"/>
                <item code="5#post_max#i#pasliste" algoitem="post_max PREND_LA_VALEUR i"/>
                <item code="3#post_max#1#pasliste" algoitem="AFFICHER post_max"/>
                <item code="8#finsi" algoitem="FIN_SI"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="4#Ce minimum a pour position:#1" algoitem="AFFICHER &quot;Ce minimum a pour position:&quot;"/>
        <item code="12#i#0#n-1" algoitem="POUR i ALLANT_DE 0 A n-1">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="6#serie[i]==min" algoitem="SI (serie[i]==min) ALORS">
                <item code="7#debutsi" algoitem="DEBUT_SI"/>
                <item code="5#post_min#i#pasliste" algoitem="post_min PREND_LA_VALEUR i"/>
                <item code="3#post_min#1#pasliste" algoitem="AFFICHER post_min"/>
                <item code="8#finsi" algoitem="FIN_SI"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="4#Dans l'ordre croissant, vos termes seront#1" algoitem="AFFICHER &quot;Dans l'ordre croissant, vos termes seront&quot;"/>
        <item code="12#j#0#n" algoitem="POUR j ALLANT_DE 0 A n">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="12#i#0#n-2" algoitem="POUR i ALLANT_DE 0 A n-2">
                <item code="13#debutpour" algoitem="DEBUT_POUR"/>
                <item code="6#serie[i]&lt;serie[i+1]" algoitem="SI (serie[i]&lt;serie[i+1]) ALORS">
                    <item code="7#debutsi" algoitem="DEBUT_SI"/>
                    <item code="5#petit#serie[i]#pasliste" algoitem="petit PREND_LA_VALEUR serie[i]"/>
                    <item code="5#grand#serie[i+1]#pasliste" algoitem="grand PREND_LA_VALEUR serie[i+1]"/>
                    <item code="5#serie#petit#i" algoitem="serie[i] PREND_LA_VALEUR petit"/>
                    <item code="5#serie#grand#i+1" algoitem="serie[i+1] PREND_LA_VALEUR grand"/>
                    <item code="8#finsi" algoitem="FIN_SI"/>
                    <item code="9#sinon" algoitem="SINON">
                        <item code="10#debutsinon" algoitem="DEBUT_SINON"/>
                        <item code="5#petit#serie[i+1]#pasliste" algoitem="petit PREND_LA_VALEUR serie[i+1]"/>
                        <item code="5#grand#serie[i]#pasliste" algoitem="grand PREND_LA_VALEUR serie[i]"/>
                        <item code="5#serie#petit#i" algoitem="serie[i] PREND_LA_VALEUR petit"/>
                        <item code="5#serie#grand#i+1" algoitem="serie[i+1] PREND_LA_VALEUR grand"/>
                        <item code="11#finsinon" algoitem="FIN_SINON"/>
                    </item>
                </item>
                <item code="5#croit#serie[i]#i" algoitem="croit[i] PREND_LA_VALEUR serie[i]"/>
                <item code="5#croit#serie[i+1]#i+1" algoitem="croit[i+1] PREND_LA_VALEUR serie[i+1]"/>
                <item code="14#finpour" algoitem="FIN_POUR"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="12#i#0#n-1" algoitem="POUR i ALLANT_DE 0 A n-1">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="3#croit#1#i" algoitem="AFFICHER croit[i]"/>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="4#Et dans l'ordre décroissant on aura: #1" algoitem="AFFICHER &quot;Et dans l'ordre décroissant on aura: &quot;"/>
        <item code="12#j#0#n" algoitem="POUR j ALLANT_DE 0 A n">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="12#i#0#n-2" algoitem="POUR i ALLANT_DE 0 A n-2">
                <item code="13#debutpour" algoitem="DEBUT_POUR"/>
                <item code="6#serie[i]&lt;serie[i+1]" algoitem="SI (serie[i]&lt;serie[i+1]) ALORS">
                    <item code="7#debutsi" algoitem="DEBUT_SI"/>
                    <item code="5#petit#serie[i]#pasliste" algoitem="petit PREND_LA_VALEUR serie[i]"/>
                    <item code="5#grand#serie[i+1]#pasliste" algoitem="grand PREND_LA_VALEUR serie[i+1]"/>
                    <item code="5#serie#grand#i" algoitem="serie[i] PREND_LA_VALEUR grand"/>
                    <item code="5#serie#petit#i+1" algoitem="serie[i+1] PREND_LA_VALEUR petit"/>
                    <item code="8#finsi" algoitem="FIN_SI"/>
                </item>
                <item code="5#decroit#serie[i]#i" algoitem="decroit[i] PREND_LA_VALEUR serie[i]"/>
                <item code="5#decroit#serie[i+1]#i+1" algoitem="decroit[i+1] PREND_LA_VALEUR serie[i+1]"/>
                <item code="14#finpour" algoitem="FIN_POUR"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="12#i#0#n-1" algoitem="POUR i ALLANT_DE 0 A n-1">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="3#decroit#1#i" algoitem="AFFICHER decroit[i]"/>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
    </item>
    <item code="102#finalgo" algoitem="FIN_ALGORITHME"/>
</Algo>
