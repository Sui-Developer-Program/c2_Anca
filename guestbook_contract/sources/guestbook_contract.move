module guestbook_contact::guestbook_contact {
    use sui::object::UID;
    use sui::tx_context::TxContext;
    use std::vector;
    use std::string;

    // GuestBook struct with key ability
    public struct GuestBook has key {
        messages: vector<Message>,
    }

    // Message struct with store and key abilities
    public struct Message has key, store {
        id: UID,
        sender: address,
        content: String,
    }

    // Initialize a GuestBook
    public fun init(_ctx: &mut TxContext): GuestBook {
        GuestBook {
            messages: vector::empty<Message>(),
        }
    }

    // Post a message
    public fun post_message(guestbook: &mut GuestBook, message: Message, _ctx: &mut TxContext) {
        vector::push_back(&mut guestbook.messages, message);
    }

    // Create a message
    public fun create_message(sender: address, content: vector<u8>, ctx: &mut TxContext): Message {
        Message {
            id: object::new(ctx),
            sender,
            content: string::utf8(content),
        }
    }
}
