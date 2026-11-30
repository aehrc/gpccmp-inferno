# frozen_string_literal: true

require 'inferno_suite_generator/core/ig_demodata'
require 'inferno_suite_generator/core/group_metadata'
require_relative 'medication/medication_read_test'
require_relative 'medication/medication_validation_test'
require_relative 'medication/medication_must_support_test'

module GPCCMPTestKit
  module GPCCMPV010_CI_BUILD
    class MedicationGroup < Inferno::TestGroup
      title 'GP CCMP Medication Tests'
      short_description 'Verify support for the server capabilities required by the GP CCMP Medication.'
      description %(
  # Background

The GPCCMP GP CCMP Medication sequence verifies that the system under test is
able to provide correct responses for Medication queries. These queries
must contain resources conforming to the GP CCMP Medication as
specified in the GPCCMP v0.1.0-ci-build Implementation Guide.

# Testing Methodology


## Must Support
Each profile contains elements marked as "must support". This test
sequence expects to see each of these elements at least once. If at
least one cannot be found, the test will fail. The test will look
through the Medication resources found in the first test for these
elements.

## Profile Validation
Each resource returned from the first search is expected to conform to
the [GP CCMP Medication](https://gpccmp.csiro.au/ig/StructureDefinition/GPCCMPMedication). Each element is checked against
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

These questionnaires in the IG read or create GP CCMP Medication resources. The tests that make the same requests list the form items that depend on them.

- **GP Chronic Condition Management Plan**: see the Must Support test

**Not tested by this group**

No test in this group makes these requests or writes these resources, so nothing checks what these forms get from them.

- **GP Chronic Condition Management Plan**
  - **Query MedicationStatement**: fetches Medication resources through _include=MedicationStatement:medication
    - Request: MedicationStatement?patient={{%patient.id}}&status=active&_include=MedicationStatement:medication
    - **Medication**: pre-fills the answer; reads id, code, code.coding \(not checked\), code.coding.system \(not checked\), code.text \(not checked\)

**Elements not checked**

The profile neither marks these elements Must Support nor requires them, so no test checks that the server returns them.

- **GP Chronic Condition Management Plan**
  - **Medication**: code: coding.system, text


      )

      id :gpccmp_v010_ci_build_medication
      run_as_group

      def self.metadata
        @metadata ||= InfernoSuiteGenerator::Generator::GroupMetadata.new(YAML.load_file(File.join(__dir__, 'medication', 'metadata.yml'), aliases: true))
      end

      test from: :gpccmp_v010_ci_build_medication_read_test
      test from: :gpccmp_v010_ci_build_medication_validation_test
      test from: :gpccmp_v010_ci_build_medication_must_support_test do
        description [description, %(
**Used in questionnaires**

Items in these questionnaires read elements of Medication that this group's tests check. A form can pre-fill an item only if the server returns the elements the item reads.

- **GP Chronic Condition Management Plan**
  - **Medication**: id, code
        )].compact.map(&:strip).join("\n\n")
      end
    end
  end
end
