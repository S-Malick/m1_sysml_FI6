package sosyValetUseCases {
    private import ScalarValues::Boolean;
    package parts {
        part def Utilisateur;
        part def Conducteur :> Utilisateur;
        part def ExploitantParking :> Utilisateur;
 
        part def SosyValet;
        part def Voiture;
        part def VoitureElectrique :> Voiture;
        part def SmartPhone;
        part def Ordinateur;
    }
 
    package useCases {
        private import sosyValetUseCases::parts::*;
 
        actor utilisateur:Utilisateur;
        actor conducteur:Conducteur ::> utilisateur;
        actor exploitant:ExploitantParking ::> utilisateur;
 
        package phase1_PreparerSaVenue {
            use case consulterPlacesLibres {
                ref actor utilisateur;
                require consultationPlacesLibres;
            }
            use case choisirModeALAvance {
                ref actor conducteur;
                require choixModeALAvance;
            }
            use case indiquerHeureDeRetour {
                ref actor conducteur;
                require indiquationHeureDeRetour;
            }
            use case indiquerBesoinDeRecharge {
                ref actor conducteur;
                require indiquationBesoinDeRecharge;
            }
            use case demanderAssistance {
                ref actor conducteur;
                require demandeAssistance;
            }
        }
 
        package phase2_ArriverEtChoisirLeMode {
            use case entrerDansLeParking {
                ref actor conducteur;
                require entreeDansParking;
            }
            use case lireLesDisponibilites {
                ref actor conducteur;
                require lectureDisponibilites;
            }
            use case choisirModeStationnement {
                ref actor conducteur;
                require choixModeStationnement;
            }
        }
 
        package phase3a_SeGarerSoiMeme {
            use case suivreLeGuidage {
                ref actor conducteur;
                requirement suiviGuidage;
            }
            use case seGarerSurUnePlaceLibre {
                ref actor conducteur;
                require stationnementSurUnePlaceLibre;
            }
        }
 
        package phase3b_DeposerSonVehicule {
            use case arreterVehiculeDansLeBox {
                ref actor conducteur;
                require arretVehiculeDansLeBox;
            }
            use case validerLaDepose {
                ref actor conducteur;
                require validationDepose;
            }
            use case confirmerLaPriseEnCharge {
                ref actor conducteur;
                require confirmationPriseEnCharge;
            }
        }
 
        package phase4_StationnerEtRecharger {
            use case suivreEtatDuVehicule {
                ref actor conducteur;
                require suiviEtatDuVehicule;
            }
            use case suivreLaRecharge {
                ref actor conducteur;
                require suiviRecharge;
            }
            use case accepterDeplacementApresCharge {
                ref actor conducteur;
                require acceptationDeplacementApresCharge;
            }
        }
 
        package phase5_RetournerAPiedAuVehicule {
            use case localiserSonVehicule {
                ref actor conducteur;
                require localisationVehicule;
            }
            use case rejoindreSonVehiculeAPied {
                ref actor conducteur;
                require rejointVehiculeAPied;
            }
            use case recupererUnObjet {
                ref actor conducteur;
                require recuperationObjet;
            }
        }
 
        package phase6_RecupererEtSortir {
            use case rejoindreSaPlaceEtSortir {
                ref actor conducteur;
                require rejointPlaceEtSortir;
            }
            use case demanderLaRestitution {
                ref actor conducteur;
                require demandeRestitution;
            }
            use case reprendreVehiculeAuBoxDeSortie {
                ref actor conducteur;
                require repriseVehiculeAuBoxDeSortie;
            }
        }
 
        package phase7_SuperviserLeParking {
            use case consulterTableauDeBord {
                ref actor exploitant;
                require consultationTableauDeBord;
            }
            use case consulterHistorique {
                ref actor exploitant;
                require consultationHistorique;
            }
            use case traiterLesAlertes {
                ref actor exploitant;
                require traitementAlertes;
            }
        }
 
        package phase8_EntretenirLeSysteme {
            use case nettoyerOuRemplacerCapteurs {
                ref actor exploitant;
                require nettoyageOuRemplacementCapteurs;
            }
            use case entretenirEnginsEtStation {
                ref actor exploitant;
                require entretienEnginEtStation;
            }
            use case verifierLesBornes {
                ref actor exploitant;
                require verificationBornes;
            }
        }
    }
}
