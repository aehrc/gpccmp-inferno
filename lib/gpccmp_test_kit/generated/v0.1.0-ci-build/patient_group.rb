# frozen_string_literal: true

require 'inferno_suite_generator/core/ig_demodata'
require 'inferno_suite_generator/core/group_metadata'
require_relative 'patient/patient_read_test'
require_relative 'patient/patient_validation_test'
require_relative 'patient/patient_must_support_test'

module GPCCMPTestKit
  module GPCCMPV010_CI_BUILD
    class PatientGroup < Inferno::TestGroup
      title 'GP CCMP Patient Tests'
      short_description 'Verify support for the server capabilities required by the GP CCMP Patient.'
      description %(
  # Background

The GPCCMP GP CCMP Patient sequence verifies that the system under test is
able to provide correct responses for Patient queries. These queries
must contain resources conforming to the GP CCMP Patient as
specified in the GPCCMP v0.1.0-ci-build Implementation Guide.

# Testing Methodology


## Must Support
Each profile contains elements marked as "must support". This test
sequence expects to see each of these elements at least once. If at
least one cannot be found, the test will fail. The test will look
through the Patient resources found in the first test for these
elements.

## Profile Validation
Each resource returned from the first search is expected to conform to
the [GP CCMP Patient](https://gpccmp.csiro.au/ig/StructureDefinition/GPCCMPPatient). Each element is checked against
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

These questionnaires in the IG read or create GP CCMP Patient resources. The tests that make the same requests list the form items that depend on them.

- **GP Chronic Condition Management Plan**: see the read and Must Support tests

**Elements not checked**

The profile neither marks these elements Must Support nor requires them, so no test checks that the server returns them.

- **GP Chronic Condition Management Plan**
  - **Preferred pronouns**: individualPronouns extension: value.coding, period.end
  - **Sex assigned at birth**: recordedSexOrGender extension: value.coding, type.coding.code, effectivePeriod.end
  - **Gender identity**: genderIdentity extension: value.coding, period.end
  - **Medicare card number**: identifier.type.coding: system, code
  - **Carers and key contacts**: contact.relationship.coding.code


      )

      id :gpccmp_v010_ci_build_patient
      run_as_group

      def self.metadata
        @metadata ||= InfernoSuiteGenerator::Generator::GroupMetadata.new(YAML.load_file(File.join(__dir__, 'patient', 'metadata.yml'), aliases: true))
      end

      test from: :gpccmp_v010_ci_build_patient_read_test do
        description [description, %(
**Used in questionnaires**

These questionnaires in the IG read Patient resources as this test does: by id, or as the resource a form is opened for. A form can pre-fill an item only if the server returns the elements the item reads. Elements marked \(not checked\) are neither Must Support nor required by the profile, so this group's tests do not check them.

- **GP Chronic Condition Management Plan**
  - **Launch context patient**: the Patient the form is opened for
    - **Name**: pre-fills the answer; reads name, name.use, name.given, name.family, name.text
    - **Preferred name**: pre-fills the answer; reads name, name.use, name.given, name.family, name.text
    - **Preferred pronouns**: pre-fills the answer; reads extension:individualPronouns.extension[value].value.coding \(not checked\), extension:individualPronouns.extension[period].value.end \(not checked\)
    - **Date of birth**: pre-fills the answer; reads birthDate
    - **Age**: pre-fills the answer; reads birthDate
    - **Sex assigned at birth**: pre-fills the answer; reads extension:recordedSexOrGender.extension[value].value.coding \(not checked\), extension:recordedSexOrGender.extension[type] \(not checked\), extension:recordedSexOrGender.extension[type].value.coding.code \(not checked\), extension:recordedSexOrGender.extension[effectivePeriod].value.end \(not checked\)
    - **Gender identity**: pre-fills the answer; reads extension:genderIdentity.extension[value].value.coding \(not checked\), extension:genderIdentity.extension[period].value.end \(not checked\)
    - **Aboriginal and/or Torres Strait Islander status**: pre-fills the answer; reads extension:indigenousStatus.value
    - **Registered for Closing the Gap PBS Co-payment Measure \(CTG\)**: pre-fills the answer; reads extension:closingTheGapRegistration.value
    - **Medicare card number**: sets the population context; reads identifier, identifier.type.coding \(not checked\), identifier.type.coding.system \(not checked\), identifier.type.coding.code \(not checked\)
    - **Home phone**: pre-fills the answer; reads telecom.value, telecom.system, telecom.use
    - **Mobile phone**: pre-fills the answer; reads telecom.value, telecom.system, telecom.use
    - **Email**: pre-fills the answer; reads telecom.value, telecom.system, telecom.use
    - **Home address**: sets the population context; reads address, address.use, address.type
    - **Postal address**: sets the population context; reads address, address.type
    - **Carers and key contacts**: sets the population context; reads contact, contact.relationship.coding \(not checked\), contact.relationship.coding.code \(not checked\)
        )].compact.map(&:strip).join("\n\n")
      end
      test from: :gpccmp_v010_ci_build_patient_validation_test
      test from: :gpccmp_v010_ci_build_patient_must_support_test do
        description [description, %(
**Used in questionnaires**

Items in these questionnaires read elements of Patient that this group's tests check. A form can pre-fill an item only if the server returns the elements the item reads.

- **GP Chronic Condition Management Plan**
  - **Name**, **Preferred name**: name: use, given, family, text
  - **Date of birth**, **Age**: birthDate
  - **Aboriginal and/or Torres Strait Islander status**: indigenousStatus extension
  - **Registered for Closing the Gap PBS Co-payment Measure \(CTG\)**: closingTheGapRegistration extension
  - **Medicare card number**: identifier
  - **Home phone**, **Mobile phone**, **Email**: telecom: value, system, use
  - **Home address**: address: use, type
  - **Postal address**: address.type
  - **Carers and key contacts**: contact
        )].compact.map(&:strip).join("\n\n")
      end
    end
  end
end
