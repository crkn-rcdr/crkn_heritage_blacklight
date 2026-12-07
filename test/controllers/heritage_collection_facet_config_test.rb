# frozen_string_literal: true

require "test_helper"

class HeritageCollectionFacetConfigTest < ActiveSupport::TestCase
  test "collectionen_path and collectionfr_path use CheckboxFacetComponent on Heritage" do
    en_facet = CatalogController.blacklight_config.facet_fields["collectionen_path"]
    fr_facet = CatalogController.blacklight_config.facet_fields["collectionfr_path"]

    assert_not_nil en_facet, "Expected collectionen_path facet to be configured"
    assert_not_nil fr_facet, "Expected collectionfr_path facet to be configured"

    assert_equal CheckboxFacetComponent, en_facet.component
    assert_equal CheckboxFacetComponent, fr_facet.component
    assert_equal 8, en_facet.limit
    assert_equal 8, fr_facet.limit
  end
end
