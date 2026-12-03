@EP-03 @US-19 @US-20 @US-21 @US-22 @US-27 @US-28
Feature: Blood Donation Centers Search and Route Consultation
  As a voluntary donor in Metropolitan Lima
  I want to search authorized blood banks by district and consult how to get there
  So that I can attend a nearby collection point safely

  Scenario: Filter blood centers by district and view center details (US-19, US-21, US-27)
    Given the donor is on the "Centros" page
    When the donor selects district "Cercado de Lima"
    And selects "Hospital Nacional Dos de Mayo"
    Then the detail panel displays the address "Av. Miguel Grau 1300, Cercado de Lima"
    And displays donation hours and blood types in highest demand

  Scenario: Consult estimated route to selected collection point (US-22)
    Given the donor has selected "Hospital Nacional Dos de Mayo" on the "Centros" page
    When the donor clicks "Cómo llegar"
    Then the system displays the estimated route and reminds the donor to bring a valid ID

  Scenario: No matching centers for search query (Unhappy Path)
    Given the donor is on the "Centros" page
    When the donor types a non-existent hospital name in the search input
    Then the system displays "No se encontraron centros con los criterios ingresados."