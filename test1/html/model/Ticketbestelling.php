<?php

class Ticketbestelling {
    public $id;
    public $aantal; 
    public $besteldatum;
    public $status;

    public function __construct($id, $aantal, $besteldatum, $status) {
        $this->id = $id;
        $this->aantal = $aantal;
        $this->besteldatum = $besteldatum;
        $this->status = $status;
    }
}