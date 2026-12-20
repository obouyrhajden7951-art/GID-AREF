/*==============================================================*/
/* Nom de SGBD :  MySQL 5.0                                     */
/* Date de création :  06/12/2026 23:20:29                      */
/*==============================================================*/


drop table if exists APPEL_OFFRE;

drop table if exists BESOIN;

drop table if exists DEPENSE;

drop table if exists ENTREPRISE;

drop table if exists ETAPE;

drop table if exists FOURNISSEUR;

drop table if exists JOURNAL;

drop table if exists LIGNE_BUDGETAIRE;

drop table if exists MODE_ACHAT;

drop table if exists OFFRE;

drop table if exists ORDRE_PAIEMENT;

drop table if exists PIECE;

drop table if exists PROFIL;

drop table if exists REJET;

drop table if exists SERVICE_DEMANDEUR;

drop table if exists UTILISATEUR;

drop table if exists VIREMENT;

/*==============================================================*/
/* Table : APPEL_OFFRE                                          */
/*==============================================================*/
create table APPEL_OFFRE
(
   ID_APPEL_OFFRE       varchar(30) not null,
   DATE_LIMITE_DEPOT    date not null,
   DATE_OUVERTURE_OFFRE date not null,
   DELAI_VALIDITE_OFFRES smallint not null,
   BUDGET_APPEL_OFFRE   decimal(15,2) not null,
   TYPE_PRESTATION_APPEL_OFFRE varchar(20) not null,
   CAUTION_PROVISOIRE   decimal(15,2) not null,
   primary key (ID_APPEL_OFFRE)
);

/*==============================================================*/
/* Table : BESOIN                                               */
/*==============================================================*/
create table BESOIN
(
   ID_BESOIN            varchar(10) not null,
   CODE_SERVICE_DEMANDEUR varchar(10) not null,
   QUANTITE_BESOIN      int not null,
   TYPE_BESOIN          varchar(50) not null,
   DATE_LANCEMENT_BESOIN date not null,
   primary key (ID_BESOIN)
);

/*==============================================================*/
/* Table : DEPENSE                                              */
/*==============================================================*/
create table DEPENSE
(
   ID_GID               char(15) not null,
   CODE_SERVICE_DEMANDEUR varchar(10) not null,
   ID_FOURNISSEUR       varchar(10) not null,
   ID_MODE              varchar(10) not null,
   ID_LIGNE             varchar(15) not null,
   ID_OP                varchar(15) not null,
   ANNEE_DEPENSE        smallint not null,
   OBJET_DEPENSE        varchar(255) not null,
   MONTANT_DEPENSE      decimal(15,2) not null,
   DATE_CREATION_DEPENSE date not null,
   ETAT_DEPENSE         varchar(12) not null default 'Brouillon',
   primary key (ID_GID)
);

/*==============================================================*/
/* Table : ENTREPRISE                                           */
/*==============================================================*/
create table ENTREPRISE
(
   ICE_ENTREPRISE       char(15) not null,
   NOM_ENTREPRISE       varchar(100) not null,
   EMAIL_ENTREPRISE     varchar(100) not null,
   TEL_ENTREPRISE       varchar(20) not null,
   RUE_ENTREPRISE       varchar(150) not null,
   CODE_POSTAL_ENTREPRISE char(5) not null,
   RIB_ENTREPRISE       char(24) not null,
   IF_ENTREPRISE        char(8) not null,
   primary key (ICE_ENTREPRISE)
);

/*==============================================================*/
/* Table : ETAPE                                                */
/*==============================================================*/
create table ETAPE
(
   ID_ETAPE             int not null auto_increment,
   ID_GID               char(15) not null,
   ID_UTILISATEUR       varchar(10) not null,
   DATE_HEURE_ETAPE     datetime not null,
   NATURE_ETAPE         varchar(25) not null,
   DECISION_ETAPE       varchar(8),
   primary key (ID_ETAPE)
);

/*==============================================================*/
/* Table : FOURNISSEUR                                          */
/*==============================================================*/
create table FOURNISSEUR
(
   ID_FOURNISSEUR       varchar(10) not null,
   NOM_FOURNISSEUR      varchar(100) not null,
   PRENOM_FOURNISSEUR   varchar(100) not null,
   EMAIL_FOURNISSEUR    varchar(100) not null,
   TEL_FOURNISSEUR      varchar(20) not null,
   primary key (ID_FOURNISSEUR)
);

/*==============================================================*/
/* Table : JOURNAL                                              */
/*==============================================================*/
create table JOURNAL
(
   ID_LOG               int not null auto_increment,
   ID_UTILISATEUR       varchar(10) not null,
   ACTION               varchar(50) not null,
   DETAIL_ACTION        varchar(255),
   DATE_HEURE_ACTION    datetime not null,
   primary key (ID_LOG)
);

/*==============================================================*/
/* Table : LIGNE_BUDGETAIRE                                     */
/*==============================================================*/
create table LIGNE_BUDGETAIRE
(
   ID_LIGNE             varchar(15) not null,
   CHAPITRE             varchar(10) not null,
   ARTICLE              varchar(10) not null,
   PARAGRAPHE           varchar(10) not null,
   CREDIT_INITIAL       decimal(15,2) not null,
   primary key (ID_LIGNE)
);

/*==============================================================*/
/* Table : MODE_ACHAT                                           */
/*==============================================================*/
create table MODE_ACHAT
(
   ID_MODE              varchar(10) not null,
   LIBELLE_MODE         varchar(50) not null,
   primary key (ID_MODE)
);

/*==============================================================*/
/* Table : OFFRE                                                */
/*==============================================================*/
create table OFFRE
(
   ID_OFFRE             varchar(10) not null,
   ID_APPEL_OFFRE       varchar(30) not null,
   ICE_ENTREPRISE       char(15) not null,
   MONTANT_UNITAIRE     decimal(10,2) not null,
   OFFRE_FINANCIERE     decimal(12,2) not null,
   OFFRE_TECHNIQUE      decimal(4,2) not null,
   STATUT_OFFRE         varchar(10) not null default 'En cours',
   primary key (ID_OFFRE)
);

/*==============================================================*/
/* Table : ORDRE_PAIEMENT                                       */
/*==============================================================*/
create table ORDRE_PAIEMENT
(
   ID_OP                varchar(15) not null,
   DATE_OP              date not null,
   MONTANT_OP           decimal(15,2) not null,
   STATUT_OP            varchar(10) not null default 'Ã‰mis',
   DATE_PAIEMENT        date,
   primary key (ID_OP)
);

/*==============================================================*/
/* Table : PIECE                                                */
/*==============================================================*/
create table PIECE
(
   ID_PIECE             varchar(15) not null,
   ID_GID               char(15) not null,
   TYPE_PIECE           varchar(30) not null,
   REF_PIECE            varchar(30) not null,
   DATE_PIECE           date not null,
   CHEMIN_FICHIER       varchar(255) not null,
   primary key (ID_PIECE)
);

/*==============================================================*/
/* Table : PROFIL                                               */
/*==============================================================*/
create table PROFIL
(
   ID_PROFIL            varchar(5) not null,
   LIBELLE_PROFIL       varchar(30) not null,
   primary key (ID_PROFIL)
);

/*==============================================================*/
/* Table : REJET                                                */
/*==============================================================*/
create table REJET
(
   ID_REJET             varchar(15) not null,
   ID_ETAPE             int not null,
   MOTIF_REJET          varchar(500) not null,
   REPONSE_REJET        varchar(500),
   DATE_REPONSE         date,
   primary key (ID_REJET)
);

/*==============================================================*/
/* Table : SERVICE_DEMANDEUR                                    */
/*==============================================================*/
create table SERVICE_DEMANDEUR
(
   CODE_SERVICE_DEMANDEUR varchar(10) not null,
   NOM_SERVICE_DEMANDEUR varchar(100) not null,
   TEL_SERVICE_DEMANDEUR varchar(20) not null,
   REGION_SERVICE_DEMANDEUR varchar(50) not null,
   VILLE_SERVICE_DEMANDEUR varchar(50) not null,
   TYPE_SERVICE_DEMANDEUR varchar(30) not null,
   primary key (CODE_SERVICE_DEMANDEUR)
);

/*==============================================================*/
/* Table : UTILISATEUR                                          */
/*==============================================================*/
create table UTILISATEUR
(
   ID_UTILISATEUR       varchar(10) not null,
   ID_PROFIL            varchar(5) not null,
   PASSWORD             varchar(255) not null,
   NOM_UTILISATEUR      varchar(50) not null,
   PRENOM_UTILISATEUR   varchar(50) not null,
   NUM_CERTIFICAT       varchar(30) not null,
   DATE_EXP_CERTIFICAT  date not null,
   COMPTE_ACTIF         tinyint not null default 1,
   primary key (ID_UTILISATEUR)
);

/*==============================================================*/
/* Table : VIREMENT                                             */
/*==============================================================*/
create table VIREMENT
(
   ID_VIREMENT          varchar(15) not null,
   ID_LIGNE             varchar(15) not null,
   LIG_ID_LIGNE         varchar(15),
   TYPE_VIREMENT        varchar(15) not null,
   DATE_VIREMENT        date not null,
   MONTANT_VIREMENT     decimal(15,2) not null,
   MOTIF_VIREMENT       varchar(255) not null,
   STATUT_VIREMENT      varchar(10) not null default 'En attente',
   primary key (ID_VIREMENT)
);

alter table BESOIN add constraint FK_EMETTRE foreign key (CODE_SERVICE_DEMANDEUR)
      references SERVICE_DEMANDEUR (CODE_SERVICE_DEMANDEUR) on delete restrict on update restrict;

alter table DEPENSE add constraint FK_DEMANDER foreign key (CODE_SERVICE_DEMANDEUR)
      references SERVICE_DEMANDEUR (CODE_SERVICE_DEMANDEUR) on delete restrict on update restrict;

alter table DEPENSE add constraint FK_GENERER2 foreign key (ID_OP)
      references ORDRE_PAIEMENT (ID_OP) on delete restrict on update restrict;

alter table DEPENSE add constraint FK_IMPUTER foreign key (ID_LIGNE)
      references LIGNE_BUDGETAIRE (ID_LIGNE) on delete restrict on update restrict;

alter table DEPENSE add constraint FK_LIVRER foreign key (ID_FOURNISSEUR)
      references FOURNISSEUR (ID_FOURNISSEUR) on delete restrict on update restrict;

alter table DEPENSE add constraint FK_UTILISER foreign key (ID_MODE)
      references MODE_ACHAT (ID_MODE) on delete restrict on update restrict;

alter table ETAPE add constraint FK_CONCERNER foreign key (ID_GID)
      references DEPENSE (ID_GID) on delete restrict on update restrict;

alter table ETAPE add constraint FK_REALISER foreign key (ID_UTILISATEUR)
      references UTILISATEUR (ID_UTILISATEUR) on delete restrict on update restrict;

alter table JOURNAL add constraint FK_ENREGISTRER foreign key (ID_UTILISATEUR)
      references UTILISATEUR (ID_UTILISATEUR) on delete restrict on update restrict;

alter table OFFRE add constraint FK_CONTENIR foreign key (ID_APPEL_OFFRE)
      references APPEL_OFFRE (ID_APPEL_OFFRE) on delete restrict on update restrict;

alter table OFFRE add constraint FK_SOUMETTRE foreign key (ICE_ENTREPRISE)
      references ENTREPRISE (ICE_ENTREPRISE) on delete restrict on update restrict;

alter table PIECE add constraint FK_JUSTIFIER foreign key (ID_GID)
      references DEPENSE (ID_GID) on delete restrict on update restrict;

alter table REJET add constraint FK_ENTRAINER foreign key (ID_ETAPE)
      references ETAPE (ID_ETAPE) on delete restrict on update restrict;

alter table UTILISATEUR add constraint FK_AVOIR foreign key (ID_PROFIL)
      references PROFIL (ID_PROFIL) on delete restrict on update restrict;

alter table VIREMENT add constraint FK_CEDER foreign key (LIG_ID_LIGNE)
      references LIGNE_BUDGETAIRE (ID_LIGNE) on delete restrict on update restrict;

alter table VIREMENT add constraint FK_RECEVOIR foreign key (ID_LIGNE)
      references LIGNE_BUDGETAIRE (ID_LIGNE) on delete restrict on update restrict;

