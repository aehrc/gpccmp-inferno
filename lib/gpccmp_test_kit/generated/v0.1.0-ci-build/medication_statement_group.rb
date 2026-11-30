# frozen_string_literal: true

require 'inferno_suite_generator/core/ig_demodata'
require 'inferno_suite_generator/core/group_metadata'
require_relative 'medication_statement/medication_statement_patient_search_test'
require_relative 'medication_statement/medication_statement_status_search_test'
require_relative 'medication_statement/medication_statement_patient_status_search_test'
require_relative 'medication_statement/medication_statement_validation_test'
require_relative 'medication_statement/medication_statement_must_support_test'
require_relative 'medication_statement/medication_statement_reference_resolution_test'

module GPCCMPTestKit
  module GPCCMPV010_CI_BUILD
    class MedicationStatementGroup < Inferno::TestGroup
      title 'GP CCMP MedicationStatement Tests'
      short_description 'Verify support for the server capabilities required by the GP CCMP MedicationStatement.'
      description %(
  # Background

The GPCCMP GP CCMP MedicationStatement sequence verifies that the system under test is
able to provide correct responses for MedicationStatement queries. These queries
must contain resources conforming to the GP CCMP MedicationStatement as
specified in the GPCCMP v0.1.0-ci-build Implementation Guide.

# Testing Methodology
## Searching
This test sequence will first perform each required search associated
with this resource. This sequence will perform searches with the
following parameters:

* patient + status

### Search Parameters
The first search uses the selected patient(s) from the prior launch sequence. Any subsequent searches will look for its parameter values from the results of the first search. For example, the `identifier` search in the patient sequence is performed by looking for an existing `Patient.identifier` from any of the resources returned in the `_id` search. If a value cannot be found this way, the search is skipped.

### Search Validation
Inferno will retrieve up to the first 20 bundle pages of the reply for
MedicationStatement resources and save them for subsequent tests. Each of
these resources is then checked to see if it matches the searched
parameters in accordance with [FHIR search
guidelines](https://www.hl7.org/fhir/search.html). The test will fail,
for example, if a Patient search for `gender=male` returns a `female`
patient.


## Must Support
Each profile contains elements marked as "must support". This test
sequence expects to see each of these elements at least once. If at
least one cannot be found, the test will fail. The test will look
through the MedicationStatement resources found in the first test for these
elements.

## Profile Validation
Each resource returned from the first search is expected to conform to
the [GP CCMP MedicationStatement](https://gpccmp.csiro.au/ig/StructureDefinition/GPCCMPMedicationStatement). Each element is checked against
teminology binding and cardinality requirements.

Elements with a required binding are validated against their bound
ValueSet. If the code/system in the element is not part of the ValueSet,
then the test will fail.

## Reference Validation
At least one instance of each external reference in elements marked as
"must support" within the resources provided by the system must resolve.
The test will attempt to read each reference found and will fail if no
read succeeds.

**Used in questionnaires**

These questionnaires in the IG read or create GP CCMP MedicationStatement resources. The tests that make the same requests list the form items that depend on them.

- **GP Chronic Condition Management Plan**: see the search by patient + status and Must Support tests

**Elements not checked**

The profile neither marks these elements Must Support nor requires them, so no test checks that the server returns them.

- **GP Chronic Condition Management Plan**
  - **Medication**: contained, medication.reference


      )

      id :gpccmp_v010_ci_build_medication_statement
      run_as_group

      def self.metadata
        @metadata ||= InfernoSuiteGenerator::Generator::GroupMetadata.new(YAML.load_file(File.join(__dir__, 'medication_statement', 'metadata.yml'), aliases: true))
      end

      test from: :gpccmp_v010_ci_build_medication_statement_patient_search_test
      test from: :gpccmp_v010_ci_build_medication_statement_status_search_test
      test from: :gpccmp_v010_ci_build_medication_statement_patient_status_search_test do
        description [description, %(
**Used in questionnaires**

These questionnaires in the IG make this search. A form can pre-fill an item only if the server returns the elements the item reads. Elements marked \(not checked\) are neither Must Support nor required by the profile, so this group's tests do not check them.

- **GP Chronic Condition Management Plan**
  - **Query MedicationStatement**: searches MedicationStatement resources
    - Request: MedicationStatement?patient={{%patient.id}}&status=active&_include=MedicationStatement:medication
    - **Recorded medications**: sets the population context
    - **Medication**: pre-fills the answer; reads contained \(not checked\), medication, medication.reference \(not checked\)
        )].compact.map(&:strip).join("\n\n")
      end
      test from: :gpccmp_v010_ci_build_medication_statement_validation_test
      test from: :gpccmp_v010_ci_build_medication_statement_must_support_test do
        description [description, %(
**Used in questionnaires**

Items in these questionnaires read elements of MedicationStatement that this group's tests check. A form can pre-fill an item only if the server returns the elements the item reads.

- **GP Chronic Condition Management Plan**
  - **Medication**: medication
        )].compact.map(&:strip).join("\n\n")
      end
      test from: :gpccmp_v010_ci_build_medication_statement_reference_resolution_test
    end
  end
end
