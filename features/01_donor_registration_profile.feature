@EP-01 @EP-02 @US-01 @US-04 @US-09 @US-10 @US-11 @US-15
Feature: Donor Blood Profile and Orientative Eligibility
  As a voluntary or potential blood donor in Metropolitan Lima
  I want to configure my blood group, district, availability and last donation date
  So that I can verify my compatibility and orientative eligibility

  Scenario: Configure blood group and consult red blood cell compatibility (US-09, US-10, US-16)
    Given the donor is on the "Mi perfil donante" page
    When the donor selects blood type "O+"
    Then the system displays "O+, A+, B+, AB+" as compatible recipients
    And displays "O+, O−" as compatible donors

  Scenario: Verify orientative eligibility after 90 days (US-11, US-12, US-15)
    Given the donor is on the "Mi perfil donante" page
    When the donor enters a last donation date more than 90 days ago
    Then the system displays the status "Estado orientativo: Apto para consultar nueva donación"
    And displays the disclaimer that final clinical screening is performed by the blood bank

  Scenario: Donor within medical rest period (Unhappy Path - US-15)
    Given the donor is on the "Mi perfil donante" page
    When the donor enters a last donation date less than 90 days ago
    Then the system displays "En periodo de descanso orientativo"
    And indicates the approximate remaining days to complete the 90-day interval