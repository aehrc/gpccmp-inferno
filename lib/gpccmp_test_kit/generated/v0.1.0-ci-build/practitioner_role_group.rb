# frozen_string_literal: true

require 'inferno_suite_generator/core/ig_demodata'
require 'inferno_suite_generator/core/group_metadata'
require_relative 'practitioner_role/practitioner_role_read_test'
require_relative 'practitioner_role/practitioner_role_id_search_test'
require_relative 'practitioner_role/practitioner_role_validation_test'
require_relative 'practitioner_role/practitioner_role_must_support_test'
require_relative 'practitioner_role/practitioner_role_reference_resolution_test'

module GPCCMPTestKit
  module GPCCMPV010_CI_BUILD
    class PractitionerRoleGroup < Inferno::TestGroup
      title 'GP CCMP PractitionerRole Tests'
      short_description 'Verify support for the server capabilities required by the GP CCMP PractitionerRole.'
      description %(
  # Background

The GPCCMP GP CCMP PractitionerRole sequence verifies that the system under test is
able to provide correct responses for PractitionerRole queries. These queries
must contain resources conforming to the GP CCMP PractitionerRole as
specified in the GPCCMP v0.1.0-ci-build Implementation Guide.

# Testing Methodology


## Must Support
Each profile contains elements marked as "must support". This test
sequence expects to see each of these elements at least once. If at
least one cannot be found, the test will fail. The test will look
through the PractitionerRole resources found in the first test for these
elements.

## Profile Validation
Each resource returned from the first search is expected to conform to
the [GP CCMP PractitionerRole](https://gpccmp.csiro.au/ig/StructureDefinition/GPCCMPPractitionerRole). Each element is checked against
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

These questionnaires in the IG read or create GP CCMP PractitionerRole resources. The tests that make the same requests list the form items that depend on them.

- **GP Chronic Condition Management Plan**: see the search by _id, read and Must Support tests

**Elements not checked**

The profile neither marks these elements Must Support nor requires them, so no test checks that the server returns them.

- **GP Chronic Condition Management Plan**
  - **Medicare provider number**: identifier: value, system


      )

      id :gpccmp_v010_ci_build_practitioner_role
      run_as_group

      def self.metadata
        @metadata ||= InfernoSuiteGenerator::Generator::GroupMetadata.new(YAML.load_file(File.join(__dir__, 'practitioner_role', 'metadata.yml'), aliases: true))
      end

      test from: :gpccmp_v010_ci_build_practitioner_role_read_test do
        description [description, %(
**Used in questionnaires**

These questionnaires in the IG read PractitionerRole resources as this test does: by id, or as the resource a form is opened for. A form can pre-fill an item only if the server returns the elements the item reads. Elements marked \(not checked\) are neither Must Support nor required by the profile, so this group's tests do not check them.

- **GP Chronic Condition Management Plan**
  - **Launch context gpccmppractitionerrole**: the PractitionerRole the form is opened for
    - **Phone**: calculates the answer; reads telecom.value, telecom.system
    - **Email**: calculates the answer; reads telecom.value, telecom.system
    - **Medicare provider number**: calculates the answer; reads identifier.value \(not checked\), identifier.system \(not checked\)
        )].compact.map(&:strip).join("\n\n")
      end
      test from: :gpccmp_v010_ci_build_practitioner_role__id_search_test do
        description [description, %(
**Used in questionnaires**

These questionnaires in the IG make this search. A form can pre-fill an item only if the server returns the elements the item reads. Elements marked \(not checked\) are neither Must Support nor required by the profile, so this group's tests do not check them.

- **GP Chronic Condition Management Plan**
  - **Query PractitionerRoleLocation**: searches PractitionerRole resources
    - Request: PractitionerRole?_id={{%gpccmppractitionerrole.id}}&_include=PractitionerRole:location
    - No item reads its results; it fetches PractitionerRole:location through _include
        )].compact.map(&:strip).join("\n\n")
      end
      test from: :gpccmp_v010_ci_build_practitioner_role_validation_test
      test from: :gpccmp_v010_ci_build_practitioner_role_must_support_test do
        description [description, %(
**Used in questionnaires**

Items in these questionnaires read elements of PractitionerRole that this group's tests check. A form can pre-fill an item only if the server returns the elements the item reads.

- **GP Chronic Condition Management Plan**
  - **Phone**, **Email**: telecom: value, system
        )].compact.map(&:strip).join("\n\n")
      end
      test from: :gpccmp_v010_ci_build_practitioner_role_reference_resolution_test
    end
  end
end
