<?php
class Beheerder extends User {
    public function __construct($id, $email, $wachtwoord, $voornaam, $achternaam) {
        parent::__construct($id, $email, $wachtwoord, $voornaam, $achternaam);
    }

    public function approveSupporter($supporterId) {
        // Logica om een supporter goed te keuren
    }
    public function rejectSupporter($supporterId) {
        // Logica om een supporter af te wijzen
    }

    public function manageUsers() {

    }

    public function manageMatches() {

    }

    public function manageStadiums() {

    }

    public function manageTeams() {

    }

    public function managePoules() {

    }
    
    public function assignReferees() {

    }

    public function approveRequest() {

    }
}