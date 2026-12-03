@EP-03 @EP-05 @US-23 @US-25 @US-36 @US-37 @US-38 @US-39 @US-42 @US-45
Feature: Urgent Blood Request Publication, Filtering and Donor Response
  As a patient relative or compatible voluntary donor
  I want to filter, publish, respond to and close urgent blood requests
  So that compatible units are coordinated rapidly without informal intermediaries

  Scenario: Filter active blood requests by blood type and urgency (US-23, US-25, US-31)
    Given the donor is on the "Solicitudes" page with active requests listed
    When the donor filters by blood type "O+" and priority "Código Rojo"
    Then the system displays only active "Código Rojo" requests requiring "O+"

  Scenario: Publish a new Code Red blood request (US-36, US-37, US-38, US-39)
    Given the requester is on the "Publicar nueva solicitud de sangre" form
    When the requester selects hospital "Hospital Nacional Dos de Mayo", blood type "O+", urgency "Código Rojo" and 3 units
    And enters coordination context "Pabellón Quirúrgico · Glóbulos rojos"
    And submits the form
    Then the new request appears at the top of the active requests list
    And the system confirms that the request was published

  Scenario: Donor confirms intention to help and requester closes request (US-42, US-45)
    Given an active "O+" request at "Hospital Nacional Dos de Mayo" has "1 de 3 unidades cubiertas"
    When a compatible donor clicks "Quiero ayudar"
    Then the progress counter updates dynamically to "2 de 3 unidades cubiertas"
    When the requester clicks "Marcar atendida" and confirms the dialog
    Then the request status changes to "Atendida" and moves to the "Atendidas" tab