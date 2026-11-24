<?php

class Scheidrechterverzoek {
    public $id;
    public $datumVerzoek;
    public $status;
    
    public function __construct($id, $datumVerzoek, $status) {
        $this->id = $id;
        $this->datumVerzoek = $datumVerzoek;
        $this->status = $status;
    }

    public function submitRequest() {

    }

    public function approveRequest() {

    }

    public function rejectRequest(){
        
    }
}