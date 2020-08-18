module OrderNumberGenerator
  extend ActiveSupport::Concern

  included do
    def generate(prefix='G')
      possible = (0..9).to_a
      length = 9

      loop do
        # Make a random number.
        random = "#{prefix}#{(0...length).map { possible.sample }.join}"
        # Use the random number if no other order exists with it.
        if Order.exists?(number: random)
          # If over half of all possible options are taken add another digit.
          length += 1 if Order.count > (10**length / 2)
        else
          break random
        end
      end
    end
  end
end
