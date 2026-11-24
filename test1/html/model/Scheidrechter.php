<?php
class Scheidsrechter extends User {
    private $beschikbaarheid;
    private $nationaliteit;   

    public function __construct($id, $email, $wachtwoord, $voornaam, $achternaam) {
        parent::__construct($id, $email, $wachtwoord, $voornaam, $achternaam);
    }

    public function getBeschikbaarheid() {
        return $this->beschikbaarheid;
    }
    
    public function getNationaliteit() {
        return $this->nationaliteit;
    }

    public function viewSchedule() {
        // Implementation for viewing scheduled matches
    }

    public function requestMatch() {

    }

    public function rejectMatch() {

    }

    public function submitMatchReport() {

    }
    
}

