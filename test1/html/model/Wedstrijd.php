<?php
class Wedstrijd {
    public $id;
    public $datum;
    public $tijd;
    public $status;
    public $ticketCapaciteit;

    public function __construct($id, $datum, $tijd, $ticketCapaciteit, $status) {
        $this->id = $id;
        $this->datum = $datum;
        $this->tijd = $tijd;
        $this->status = $status;
        $this->ticketCapaciteit = $ticketCapaciteit;
    }

}