<?php
class Wedstrijdverslag {
    public $id;
    public $scoreThuis;
    public $scoreUit;
    public $geleKaarten;
    public $rodeKaarten;
    public $opmerkingen;
    
    public function __construct($id, $scoreThuis, $scoreUit, $geleKaarten, $rodeKaarten, $opmerkingen) {
        $this->id = $id;
        $this->scoreThuis = $scoreThuis;
        $this->scoreUit = $scoreUit;
        $this->geleKaarten = $geleKaarten;
        $this->rodeKaarten = $rodeKaarten;
        $this->opmerkingen = $opmerkingen;
    }
    
    public function submitReport() {
        // Implementation for submitting the match report
    }
    
    public function editReport() {
        // Implementation for editing the match report
    }
}