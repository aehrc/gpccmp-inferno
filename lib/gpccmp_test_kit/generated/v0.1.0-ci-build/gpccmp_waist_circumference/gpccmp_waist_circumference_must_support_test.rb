# frozen_string_literal: true

require 'inferno_suite_generator/test_modules/must_support_test'
require 'inferno_suite_generator/core/group_metadata'

module GPCCMPTestKit
  module GPCCMPV010_CI_BUILD
    class GpccmpWaistCircumferenceMustSupportTest < Inferno::Test
      include InfernoSuiteGenerator::MustSupportTest

      title 'All must support elements are provided in the Observation resources returned'
      description %(
        GPCCMP Responders SHALL be capable of populating all data elements as
        part of the query results as specified by the GPCCMP Server Capability
        Statement. This test will look through the Observation resources
        found previously for the following must support elements:

        * Observation.category
        * Observation.category:VSCat
        * Observation.category:VSCat.coding
        * Observation.category:VSCat.coding.code
        * Observation.category:VSCat.coding.system
        * Observation.code
        * Observation.code.coding:loincWaistCircumCode
        * Observation.component
        * Observation.component.code
        * Observation.component.dataAbsentReason
        * Observation.component.value[x]
        * Observation.dataAbsentReason
        * Observation.effective[x]
        * Observation.status
        * Observation.subject
        * Observation.value[x]
        * Observation.value[x]:valueBoolean
        * Observation.value[x]:valueCodeableConcept
        * Observation.value[x]:valueDateTime
        * Observation.value[x]:valueInteger
        * Observation.value[x]:valuePeriod
        * Observation.value[x]:valueQuantity
        * Observation.value[x]:valueQuantity.code
        * Observation.value[x]:valueQuantity.system
        * Observation.value[x]:valueQuantity.value
        * Observation.value[x]:valueRange
        * Observation.value[x]:valueRatio
        * Observation.value[x]:valueSampledData
        * Observation.value[x]:valueString
        * Observation.value[x]:valueTime
      )

      id :gpccmp_v010_ci_build_gpccmp_waist_circumference_must_support_test

      def resource_type
        'Observation'
      end

      def self.metadata
        @metadata ||= InfernoSuiteGenerator::Generator::GroupMetadata.new(YAML.load_file(File.join(__dir__, 'metadata.yml'), aliases: true))
      end

      def scratch_resources
        scratch[:gpccmp_waist_circumference_resources] ||= {}
      end

      run do
        perform_must_support_test(all_scratch_resources)
      end
    end
  end
end
