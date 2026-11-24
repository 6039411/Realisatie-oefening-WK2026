<?php

class Team {
    public $id;
    public $landnaam;
    public $fifaRanking;

   public function __construct($id, $landnaam, $fifaRanking) {
        $this ->id = $id;
        $this ->landnaam = $landnaam;
        $this ->fifaranking = $fifaRanking;
    }
}