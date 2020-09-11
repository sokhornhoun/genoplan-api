module StripeUser
  extend ActiveSupport::Concern

  included do
    # retrieve stripe customer id
    def retrieve_stripe_customer_id_from_token(token)
      customer = stripe_customer_id.present? ? (Stripe::Customer.retrieve(stripe_customer_id) rescue nil) : nil
      if !customer or customer['deleted']
        customer = Stripe::Customer.create(
          description: 'Genoplan',
          email: email,
          source: token,
          name: "#{last_name_kanji} #{first_name_kanji}",
        )
        if customer['id']
          self.stripe_customer_id = customer['id']
          self.save!
        end
      end
      stripe_customer_id
    end

    # create card from stripe token
    def retrieve_stripe_card_from_token(token)
      ret = Stripe::Token.retrieve(token)
      token_card = ret['card']

      # list all user's cards to check duplicated card
      starting = nil
      looking_for_card = true
      is_found = false
      while looking_for_card do
        cards = Stripe::Customer.list_sources(
          stripe_customer_id,
          {object: 'card', starting_after: starting, limit: 10},
        )
        looking_for_card = cards['has_more']
        cards['data'].each {|existing_card|
          if(token_card['fingerprint'] == existing_card['fingerprint'] and
            token_card['exp_month'] == existing_card['exp_month'] and
            token_card['exp_year'] == existing_card['exp_year'])
            token_card = existing_card
            is_found = true
          end
        }
        break if is_found
        starting = cards['data'].last
      end
      
      # create card if not found
      if !is_found
        token_card = Stripe::Customer.create_source(
          stripe_customer_id,
          {source: token},
        )
      end
      token_card['id']
    end
  end
end