import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_8
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DropboxContracts2.Team.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecondaryEmails: SecondaryEmails.Interface, Sendable {
        public protocol Interface {
            func add(
                _ request: DropboxContracts2.Team.Members.SecondaryEmails.Request.Add
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.SecondaryEmails.Reply.AddHeaders, Dropbox.TeamAddSecondaryEmailsResult>
            func delete(
                _ request: DropboxContracts2.Team.Members.SecondaryEmails.Request.Delete
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.SecondaryEmails.Reply.DeleteHeaders, Dropbox.TeamDeleteSecondaryEmailsResult>
            func resendVerificationEmails(
                _ request: DropboxContracts2.Team.Members.SecondaryEmails.Request.ResendVerificationEmails
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts2.Team.Members.SecondaryEmails.Reply.ResendVerificationEmailsHeaders, Dropbox.TeamResendVerificationEmailResult>
        }
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails: HTTP.Interface {}

extension DropboxContracts2.Team.Members.SecondaryEmails.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/secondary_emails/add"
        HTTP.Body.json(DropboxContracts2.Team.Members.SecondaryEmails.Request.Add.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.SecondaryEmails.Reply.AddHeaders>, HTTP.Reply.JSON<Dropbox.TeamAddSecondaryEmailsResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.SecondaryEmails.Reply.AddHeaders.self), HTTP.Reply.JSON(Dropbox.TeamAddSecondaryEmailsResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/secondary_emails/delete"
        HTTP.Body.json(DropboxContracts2.Team.Members.SecondaryEmails.Request.Delete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.SecondaryEmails.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamDeleteSecondaryEmailsResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts2.Team.Members.SecondaryEmails.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Dropbox.TeamDeleteSecondaryEmailsResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.ResendVerificationEmails: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/team/members/secondary_emails/resend_verification_emails"
        HTTP.Body.json(DropboxContracts2.Team.Members.SecondaryEmails.Request.ResendVerificationEmails.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DropboxContracts2.Team.Members.SecondaryEmails.Reply.ResendVerificationEmailsHeaders>,
                HTTP.Reply.JSON<Dropbox.TeamResendVerificationEmailResult.Codec>
            >,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(DropboxContracts2.Team.Members.SecondaryEmails.Reply.ResendVerificationEmailsHeaders.self),
                HTTP.Reply.JSON(Dropbox.TeamResendVerificationEmailResult.coder)
            ),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails {
    public enum Request {}
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var newSecondaryEmails: [Dropbox.TeamUserSecondaryEmailsArg]

        public init(newSecondaryEmails: [Dropbox.TeamUserSecondaryEmailsArg]) {
            self.newSecondaryEmails = newSecondaryEmails
        }
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var emailsToDelete: [Dropbox.TeamUserSecondaryEmailsArg]

        public init(emailsToDelete: [Dropbox.TeamUserSecondaryEmailsArg]) {
            self.emailsToDelete = emailsToDelete
        }
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResendVerificationEmails: Hashable, Sendable, JSON.Coded {
        public var emailsToResend: [Dropbox.TeamUserSecondaryEmailsArg]

        public init(emailsToResend: [Dropbox.TeamUserSecondaryEmailsArg]) {
            self.emailsToResend = emailsToResend
        }
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails {
    public enum Reply {}
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Reply {
    public struct AddHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Reply {
    public struct ResendVerificationEmailsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Reply.AddHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Reply.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Reply.DeleteHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Reply.ResendVerificationEmailsHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts2.Team.Members.SecondaryEmails.Reply.ResendVerificationEmailsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
