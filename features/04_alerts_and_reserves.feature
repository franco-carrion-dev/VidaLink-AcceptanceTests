@EP-04 @EP-06 @US-29 @US-30 @US-34 @US-35 @US-46 @US-47 @US-49 @US-50
Feature: Alert Preferences, City Blood Reserves and Voluntary Campaigns
  As a registered donor
  I want to manage my alert preferences, check blood reserve levels and enroll in campaigns
  So that I avoid notification fatigue and participate proactively

  Scenario: Configure alert preferences and coverage radius (US-29, US-30, US-34)
    Given the donor is on the "Preferencias de alertas" section in "Mi perfil donante"
    When the donor enables compatibility and proximity alerts and selects radius "10 km"
    And clicks "Guardar preferencias"
    Then the system confirms "Preferencias guardadas correctamente (radio activo: 10 km)."

  Scenario: Mark received alerts as read (US-35)
    Given the donor has 2 unread alerts in the inbox
    When the donor clicks "Marcar leídas"
    Then the unread alerts counter updates to "0"

  Scenario: Consult blood reserves and register attendance for a campaign (US-46, US-47, US-50)
    Given the user opens the "Reservas y campañas" page
    Then the system displays reserve levels by blood type highlighting critical stock in "O−" and "O+"
    When the user clicks "Confirmar asistencia" on "Gran Campaña Solidaria Parque de la Amistad"
    Then the enrolled count increments by 1 and the button changes to "Asistencia registrada"