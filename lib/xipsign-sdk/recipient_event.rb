# frozen_string_literal: true

module XipSignSdk
  # The recipient an event tells of. An event of a recipient's turn, as recipient.signed is, carries
  # recipient_id in its data, which is read as the Envelope and so holds no such member.
  module RecipientEvent
    # The id of the recipient whose turn the event tells of, one of its envelope's recipients, or nil
    # where it tells of none, as an envelope's event does.
    #
    # @return [String, nil]
    attr_reader :recipient_id

    # Writes recipient_id back into the event's data, so that to_hash, and a print of the event,
    # leave it in.
    def to_hash
      written = super
      written[:data] = written[:data].merge(recipient_id: @recipient_id) if @recipient_id && written[:data]
      written
    end

    # Two events that tell of different recipients' turns are not alike.
    def ==(other)
      super && recipient_id == other.recipient_id
    end

    # Reads recipient_id from the event's data as the event is read.
    module Reading
      def build_from_hash(attributes)
        event = super
        data = event && attributes.transform_keys(&:to_s)['data']
        recipient = data.is_a?(Hash) ? data.transform_keys(&:to_s)['recipient_id'] : nil
        event.instance_variable_set(:@recipient_id, recipient) if recipient.is_a?(String)
        event
      end
    end
  end

  WebhookEvent.prepend(RecipientEvent)
  WebhookEvent.singleton_class.prepend(RecipientEvent::Reading)

  private_constant :RecipientEvent
end
