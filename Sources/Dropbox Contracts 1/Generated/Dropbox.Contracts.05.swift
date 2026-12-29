import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DropboxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            func deleteManualContacts() async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Contacts.Reply.DeleteManualContactsHeaders, HTTP.Reply.Nothing>
            func deleteManualContactsBatch(
                _ request: DropboxContracts1.Contacts.Request.DeleteManualContactsBatch
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Contacts.Reply.DeleteManualContactsBatchHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension DropboxContracts1.Contacts: HTTP.Interface {}

extension DropboxContracts1.Contacts.DeleteManualContacts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/contacts/delete_manual_contacts"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Contacts.Reply.DeleteManualContactsHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Contacts.Reply.DeleteManualContactsHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Contacts.DeleteManualContactsBatch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/contacts/delete_manual_contacts_batch"
        HTTP.Body.json(DropboxContracts1.Contacts.Request.DeleteManualContactsBatch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Contacts.Reply.DeleteManualContactsBatchHeaders>, HTTP.Reply.Nothing>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Contacts.Reply.DeleteManualContactsBatchHeaders.self), HTTP.Reply.Nothing()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Contacts {
    public enum Request {}
}

extension DropboxContracts1.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteManualContactsBatch: Hashable, Sendable, JSON.Coded {
        public var emailAddresses: [String]
        public var jsonBody: Dropbox.GoogleApiHttpBody?

        public init(emailAddresses: [String], jsonBody: Dropbox.GoogleApiHttpBody? = nil) {
            self.emailAddresses = emailAddresses
            self.jsonBody = jsonBody
        }
    }
}

extension DropboxContracts1.Contacts {
    public enum Reply {}
}

extension DropboxContracts1.Contacts.Reply {
    public struct DeleteManualContactsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Contacts.Reply {
    public struct DeleteManualContactsBatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Contacts.Reply.DeleteManualContactsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Contacts.Reply.DeleteManualContactsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Contacts.Reply.DeleteManualContactsBatchHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Contacts.Reply.DeleteManualContactsBatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
