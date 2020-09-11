module PromoCodeGenerator
  extend ActiveSupport::Concern

  included do
    def generate(prefix='C')
      possible = (0..9).to_a
      length = 6

      loop do
        # Make a random number.
        random = "#{prefix}#{(0...length).map { possible.sample }.join}"
        # Use the random number if no other code exists with it.
        if PromotionCode.exists?(code: random)
          # If over half of all possible options are taken add another digit.
          length += 1 if PromotionCode.count > (10**length / 2)
        else
          break random
        end
      end
    end
  end
end
