require "test_helper"

class ProductTest < ActiveSupport::TestCase
# test "the truth" do
#   assert true
# end
include ActionMailer::TestHelper
puts "PRODUCT TEST LOADED"


  test "sends email notifications when back in stock" do
    product = products(:tshirt)

    # Set product out of stock
    product.update(inventory_count: 0)

    assert_emails 2 do
      product.update(inventory_count: 99)
    end
  end

  test "sanity check" do
    assert true
  end
end
