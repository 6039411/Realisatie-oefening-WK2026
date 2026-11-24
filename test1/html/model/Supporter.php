<?php
class Supporter extends User {
    private $adres;
    private $postcode;
    private $woonplaats;
    private $land;
    private $indetiteitsbewijs;
    private $fanID;
    private $status; 

    public function __construct($id, $email, $wachtwoord, $voornaam, $achternaam, $adres, $postcode, $woonplaats, $land) {
        parent::__construct($id, $email, $wachtwoord, $voornaam, $achternaam);
        $this->adres = $adres;
        $this->postcode = $postcode;
        $this->woonplaats = $woonplaats;
        $this->land = $land;
    }

    public function getAdres() {
        return $this->adres;
    }

    public function getPostcode() {
        return $this->postcode;
    }

    public function getWoonplaats() {
        return $this->woonplaats;
    }

    public function getLand() {
        return $this->land;
    }

    public function register() {

    }

    public function uploadID() {

    }

    public function viewFanID() {

    }

    public function editTicketOrder() {

    }

    public function cancelTicketOrder() {
        
    }
}
