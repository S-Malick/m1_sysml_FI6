package sosyValetExigences {
    private import ScalarValues::Boolean;
    package parts {
        part def SosyValet;

        /* acteurs */
        part def Conducteur;
        part def Exploitant;

        /* composants ajout√©s lors de l'examen des exigences */
        part def EnginTransport;
        part def CapteurMasse;
        part def DetecteurPersonnes;
        part def CapteurOrientation;
        part def ModuleAutodiagnostic;
        part def CapteurPlace;
        part def CapteurBox;
        part def BoxDepose;
        part def BoxSortie;
        part def PanneauEntree;
        part def BorneRecharge;
        part def ConnecteurRecharge;
        part def UniteAlimentationElectrique;
        part def UniteCommunicationSansFil;
        part def ServeurSupervision;
        part def BaseDonnees;
        part def GestionnaireRecharge;
        part def PlanificateurTrajets;
        part def ModuleLocalisation;
        part def ApplicationConducteur;
        part def Chatbot;
        part def TableauBordExploitant;

        /* √©l√©ments de l'architecture logique */
        part def DialogueMode;
        part def CarteGuidage;
        part def SuiviVehicule;
        part def Notification;
        part def VueOccupation;
        part def SuiviRecharges;
        part def JournalEvenements;
    }
 
    package requirements {
        private import sosyValetExigences::parts::*;
 
        requirement specificationsSosyValet {
            doc /* le système répond au besoin de stationnement mixte : les conducteurs se garent eux-mêmes
                   ou confient leur v√©hicule au voiturier automatique, avec recharge partag√©e. */
        }
 
        requirement fonctions :> specificationsSosyValet {
            doc /* le système doit réaliser les fonctions attendues par les conducteurs et l'exploitant. */
        }
        requirement affichagePlacesLibres :> fonctions {
            doc /* le système doit afficher en temps r√©el les places libres et les box de dépose disponibles. */
        }
        requirement choixDuMode :> fonctions {
            doc /* le conducteur doit pouvoir choisir entre stationnement libre et voiturier, à l'avance ou à l'entrée. */
        }
        requirement guidageConducteur :> fonctions {
            doc /* le système doit guider le conducteur jusqu'à une place libre via l'application. */
        }
        requirement priseEnChargeVehicule :> fonctions {
            doc /* le système doit prendre en charge le v√©hicule déposé au box et le transporter jusqu'à une place (F1). */
        }
        requirement rechargePartagee :> fonctions {
            doc /* le système doit recharger √† tour de rôle les véhicules électriques puis libérer la borne (F2). */
        }
        requirement accesAPiedAuVehicule :> fonctions {
            doc /* le conducteur doit pouvoir localiser son véhicule et s'y rendre à pied à tout moment. */
        }
        requirement restitutionVehicule :> fonctions {
            doc /* le système doit restituer le véhicule au box de sortie, tourné dans le sens de la sortie. */
        }
        requirement assistanceConducteur :> fonctions {
            doc /* le conducteur doit pouvoir poser ses questions au chatbot de l'application. */
        }
        requirement supervisionParking :> fonctions {
            doc /* l'exploitant doit pouvoir suivre l'occupation, les v√©hicules, les engins, les recharges et l'historique. */
        }
 
        requirement interactionsMaterielles :> specificationsSosyValet {
            doc /* le système doit pouvoir interagir avec les véhicules, les personnes et son environnement. */
        }
        requirement detectionOccupationPlaces :> interactionsMaterielles {
            doc /* le dispositif doit détecter la présence ou l'absence d'un véhicule sur chaque place. */
        }
        requirement detectionPersonnes :> interactionsMaterielles {
            doc /* les engins doivent d√©tecter les pi√©tons et s'arr√™ter d√®s qu'une personne est proche. */
        }
        requirement verificationAvantDeplacement :> interactionsMaterielles {
            doc /* le système doit vérifier qu'aucune personne n'est dans le véhicule ni autour avant de le déplacer. */
        }
        requirement connexionSansFil :> interactionsMaterielles {
            doc /* le dispositif doit communiquer sans fil avec les smartphones et le tableau de bord. */
        }
        requirement affichagePanneau :> interactionsMaterielles {
            doc /* le panneau d'entrée doit afficher les disponibilités et les modes proposés. */
        }
        requirement raccordementBornes :> interactionsMaterielles {
            doc /* le système doit pouvoir raccorder les v√©hicules électriques aux bornes de recharge. */
        }
        requirement compatibiliteElectrique :> interactionsMaterielles {
            doc /* le système est compatible avec le réseau électrique du parking et la puissance disponible. */
        }
        requirement maintenanceFacilitee :> interactionsMaterielles {
            doc /* les capteurs doivent être remplaçables sans travaux et les engins doivent s'autodiagnostiquer. */
        }

        requirement contraintes :> specificationsSosyValet {
            doc /* le système doit respecter les contraintes de sécurité, de normes, de performance et de coût. */
        }
        requirement dureeRestitution :> contraintes {
            doc /* le véhicule doit être restitu√© au box de sortie en moins de 3 minutes après la demande. */
        }
        requirement masseVehiculeMax :> contraintes {
            doc /* l'engin doit refuser tout véhicule dont la masse d√©passe sa capacité (2 500 kg). */
        }
        requirement securiteEquipement :> contraintes {
            doc /* le système doit respecter les exigences de sécurité des équipements de stationnement motorisés (EN 14010). */
        }
        requirement securiteRecharge :> contraintes {
            doc /* les équipements de recharge doivent respecter la norme IEC 61851-1. */
        }
        requirement protectionDonnees :> contraintes {
            doc /* les données de plaques, d'horaires et de localisation doivent être limitées et protégées (RGPD). */
        }
        requirement accessibilitePMR :> contraintes {
            doc /* les box de dépose et les allées doivent rester accessibles aux personnes à mobilité réduite. */
        }
        requirement adaptationParkingExistant :> contraintes {
            doc /* le système doit s'installer dans un parking existant sans modifier sa structure. */
        }
        requirement coutParPlace :> contraintes {
            doc /* le coût de développement et le coût unitaire par place doivent rester maîtrisés. */
        }
    }

    package casUtilisation {
        private import sosyValetExigences::parts::*;
        private import sosyValetExigences::requirements::*;

        use case afficherDisponibilites {
            ref actor conducteur : Conducteur;
            require affichagePlacesLibres;
        }
        use case choisirMode {
            ref actor conducteur : Conducteur;
            require choixDuMode;
        }
        use case etreGuide {
            ref actor conducteur : Conducteur;
            require guidageConducteur;
        }
        use case deposerVehicule {
            ref actor conducteur : Conducteur;
            require priseEnChargeVehicule;
        }
        use case rechargerVehicule {
            ref actor conducteur : Conducteur;
            require rechargePartagee;
        }
        use case retrouverVehicule {
            ref actor conducteur : Conducteur;
            require accesAPiedAuVehicule;
        }
        use case recupererVehicule {
            ref actor conducteur : Conducteur;
            require restitutionVehicule;
        }
        use case interrogerChatbot {
            ref actor conducteur : Conducteur;
            require assistanceConducteur;
        }
        use case superviserParking {
            ref actor exploitant : Exploitant;
            require supervisionParking;
        }
    }

    package recette {
        private import sosyValetExigences::requirements::*;

        verification fonctionsVerifiees {
            verify fonctions;
        }
        verification disponibilitesAffichees {
            verify affichagePlacesLibres;
        }
        verification modeChoisi {
            verify choixDuMode;
        }
        verification conducteurGuide {
            verify guidageConducteur;
        }
        verification vehiculePrisEnCharge {
            verify priseEnChargeVehicule;
        }
        verification rechargeTourDeRole {
            verify rechargePartagee;
        }
        verification vehiculeLocalise {
            verify accesAPiedAuVehicule;
        }
        verification vehiculeRestitue {
            verify restitutionVehicule;
        }
        verification chatbotOperationnel {
            verify assistanceConducteur;
        }
        verification parkingSupervise {
            verify supervisionParking;
        }
    }

    package controle {
        private import sosyValetExigences::requirements::*;

        verification contraintesControlees {
            verify contraintes;
        }
        verification controleDureeRestitution {
            verify dureeRestitution;
        }
        verification controleMasseVehicule {
            verify masseVehiculeMax;
        }
        verification controleSecuriteEquipement {
            verify securiteEquipement;
        }
        verification controleSecuriteRecharge {
            verify securiteRecharge;
        }
        verification controleProtectionDonnees {
            verify protectionDonnees;
        }
        verification controleAccessibilitePMR {
            verify accessibilitePMR;
        }
        verification controleAdaptationParking {
            verify adaptationParkingExistant;
        }
        verification controleCoutParPlace {
            verify coutParPlace;
        }
    }

    package composants {
        private import sosyValetExigences::parts::*;
        private import sosyValetExigences::requirements::*;

        part sosyValet : SosyValet {
            satisfy specificationsSosyValet;
            satisfy interactionsMaterielles;
        }
        part enginTransport : EnginTransport {
            satisfy priseEnChargeVehicule;
            satisfy restitutionVehicule;
            satisfy dureeRestitution;
            satisfy securiteEquipement;
        }
        part capteurMasse : CapteurMasse {
            satisfy masseVehiculeMax;
        }
        part detecteurPersonnes : DetecteurPersonnes {
            satisfy detectionPersonnes;
            satisfy securiteEquipement;
        }
        part capteurOrientation : CapteurOrientation {
            satisfy restitutionVehicule;
        }
        part moduleAutodiagnostic : ModuleAutodiagnostic {
            satisfy maintenanceFacilitee;
        }
        part capteurPlace : CapteurPlace {
            satisfy detectionOccupationPlaces;
            satisfy maintenanceFacilitee;
            satisfy adaptationParkingExistant;
        }
        part capteurBox : CapteurBox {
            satisfy verificationAvantDeplacement;
        }
        part boxDepose : BoxDepose {
            satisfy priseEnChargeVehicule;
            satisfy accessibilitePMR;
        }
        part boxSortie : BoxSortie {
            satisfy restitutionVehicule;
            satisfy accessibilitePMR;
        }
        part panneauEntree : PanneauEntree {
            satisfy affichagePanneau;
            satisfy affichagePlacesLibres;
            satisfy choixDuMode;
        }
        part borneRecharge : BorneRecharge {
            satisfy rechargePartagee;
            satisfy raccordementBornes;
            satisfy securiteRecharge;
        }
        part connecteurRecharge : ConnecteurRecharge {
            satisfy raccordementBornes;
            satisfy securiteRecharge;
        }
        part uniteAlimentationElectrique : UniteAlimentationElectrique {
            satisfy compatibiliteElectrique;
        }
        part uniteCommunicationSansFil : UniteCommunicationSansFil {
            satisfy connexionSansFil;
        }
        part serveurSupervision : ServeurSupervision {
            satisfy affichagePlacesLibres;
            satisfy supervisionParking;
        }
        part baseDonnees : BaseDonnees {
            satisfy protectionDonnees;
            satisfy supervisionParking;
        }
        part gestionnaireRecharge : GestionnaireRecharge {
            satisfy rechargePartagee;
        }
        part planificateurTrajets : PlanificateurTrajets {
            satisfy priseEnChargeVehicule;
            satisfy dureeRestitution;
        }
        part moduleLocalisation : ModuleLocalisation {
            satisfy guidageConducteur;
            satisfy accesAPiedAuVehicule;
        }
        part applicationConducteur : ApplicationConducteur {
            satisfy choixDuMode;
            satisfy guidageConducteur;
            satisfy accesAPiedAuVehicule;
            satisfy protectionDonnees;
        }
        part chatbot : Chatbot {
            satisfy assistanceConducteur;
        }
        part tableauBordExploitant : TableauBordExploitant {
            satisfy supervisionParking;
            satisfy connexionSansFil;
        }
    }

    package architecturePhysique {
        private import sosyValetExigences::parts::*;

        part sosyValet : SosyValet {
            part panneauEntree : PanneauEntree;
            part boxDepose : BoxDepose[1..*] {
                part capteurBox : CapteurBox;
            }
            part boxSortie : BoxSortie[1..*];
            part capteurPlace : CapteurPlace[1..*];
            part enginTransport : EnginTransport[1..*] {
                part capteurMasse : CapteurMasse;
                part detecteurPersonnes : DetecteurPersonnes[1..*];
                part capteurOrientation : CapteurOrientation;
                part moduleAutodiagnostic : ModuleAutodiagnostic;
                part uniteCommunicationSansFil : UniteCommunicationSansFil;
            }
            part borneRecharge : BorneRecharge[0..*] {
                part connecteurRecharge : ConnecteurRecharge;
            }
            part serveurSupervision : ServeurSupervision {
                part uniteCommunicationSansFil : UniteCommunicationSansFil;
            }
            part uniteAlimentationElectrique : UniteAlimentationElectrique;
        }
    }

    package architectureLogique {
        private import sosyValetExigences::parts::*;

        part logicielSupervision : ServeurSupervision {
            part baseDonnees : BaseDonnees;
            part gestionnaireRecharge : GestionnaireRecharge;
            part planificateurTrajets : PlanificateurTrajets;
            part moduleLocalisation : ModuleLocalisation;
        }

        part applicationConducteur : ApplicationConducteur {
            part dialogueMode : DialogueMode;
            part carteGuidage : CarteGuidage;
            part suiviVehicule : SuiviVehicule;
            part chatbot : Chatbot;
            part notifications : Notification[0..*];
        }

        part tableauBordExploitant : TableauBordExploitant {
            part vueOccupation : VueOccupation;
            part suiviRecharges : SuiviRecharges;
            part journalEvenements : JournalEvenements[0..*];
        }

        /* ===== Allocations : partie logique -> partie physique ===== */
        /* instances ajout√©es pour r√©aliser les allocations */
        part smartphone : SmartPhone;
        part posteExploitant : PosteExploitant;

        allocate applicationConducteur to smartphone;
        allocate logicielSupervision to sosyValet.serveurSupervision;
        allocate tableauBordExploitant to posteExploitant;

    }
}

