public import Byte
import Coder_Macros
public import Dropbox_Types
public import Dropbox_Types_1
public import Form
public import Form_JSON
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

extension DropboxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            func deleteProfilePhoto(_ request: JSON) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Account.Reply.DeleteProfilePhotoHeaders, JSON>
            func getPhoto(_ headers: DropboxContracts1.Account.Request.GetPhotoHeaders) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Account.Reply.GetPhotoHeaders, [Byte]>
            func setProfilePhoto(
                _ request: DropboxContracts1.Account.Request.SetProfilePhoto
            ) async throws(Dropbox.Failure) -> HTTP.Reply.Message<DropboxContracts1.Account.Reply.SetProfilePhotoHeaders, Dropbox.AccountSetProfilePhotoResult>
        }
    }
}

extension DropboxContracts1.Account: HTTP.Interface {}

extension DropboxContracts1.Account.DeleteProfilePhoto: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/account/delete_profile_photo"
        HTTP.Body.json(JSON.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Account.Reply.DeleteProfilePhotoHeaders>, HTTP.Reply.JSON<JSON.Codec>>, Dropbox.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Account.Reply.DeleteProfilePhotoHeaders.self), HTTP.Reply.JSON(JSON.coder)), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Account.GetPhoto: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/account/get_photo"
        HTTP.Header.record(DropboxContracts1.Account.Request.GetPhotoHeaders.self)
        HTTP.Target.Origin("https://content.dropboxapi.com")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Account.Reply.GetPhotoHeaders>, HTTP.Reply.Octets>, Dropbox.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Account.Reply.GetPhotoHeaders.self), HTTP.Reply.Octets()), or: Dropbox.Failure.refusal)
    }
}

extension DropboxContracts1.Account.SetProfilePhoto: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/account/set_profile_photo"
        HTTP.Body.json(DropboxContracts1.Account.Request.SetProfilePhoto.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DropboxContracts1.Account.Reply.SetProfilePhotoHeaders>, HTTP.Reply.JSON<Dropbox.AccountSetProfilePhotoResult.Codec>>,
            Dropbox.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(DropboxContracts1.Account.Reply.SetProfilePhotoHeaders.self), HTTP.Reply.JSON(Dropbox.AccountSetProfilePhotoResult.coder)),
            or: Dropbox.Failure.refusal
        )
    }
}

extension DropboxContracts1.Account {
    public enum Request {}
}

extension DropboxContracts1.Account.Request {
    public struct GetPhotoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var argument: Dropbox.AccountAccountPhotoGetArg

        public init(argument: Dropbox.AccountAccountPhotoGetArg) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Account.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetProfilePhoto: Hashable, Sendable, JSON.Coded {
        public var photo: Dropbox.AccountPhotoSourceArgBase64Data

        public init(photo: Dropbox.AccountPhotoSourceArgBase64Data) {
            self.photo = photo
        }
    }
}

extension DropboxContracts1.Account {
    public enum Reply {}
}

extension DropboxContracts1.Account.Reply {
    public struct DeleteProfilePhotoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Account.Reply {
    public struct GetPhotoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var result: Dropbox.AccountAccountPhotoGetResult
        public var requestId: String?

        public init(result: Dropbox.AccountAccountPhotoGetResult, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Account.Reply {
    public struct SetProfilePhotoHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Account.Reply.DeleteProfilePhotoHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Account.Reply.DeleteProfilePhotoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Account.Request.GetPhotoHeaders {
    public static var names: [String] { ["Dropbox-API-Arg"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(argument: values.argument.value)
    }

    public var values: Values { .init(argument: .init(argument)) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Account.Request.GetPhotoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Arg")
        public var argument: JSON.Text<Dropbox.AccountAccountPhotoGetArg>

        public init(argument: JSON.Text<Dropbox.AccountAccountPhotoGetArg>) {
            self.argument = argument
        }
    }
}

extension DropboxContracts1.Account.Reply.GetPhotoHeaders {
    public static var names: [String] { ["Dropbox-API-Result", "X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(result: values.result.value, requestId: values.requestId)
    }

    public var values: Values { .init(result: .init(result), requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Account.Reply.GetPhotoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Dropbox-API-Result")
        public var result: JSON.Text<Dropbox.AccountAccountPhotoGetResult>
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(result: JSON.Text<Dropbox.AccountAccountPhotoGetResult>, requestId: String? = nil) {
            self.result = result
            self.requestId = requestId
        }
    }
}

extension DropboxContracts1.Account.Reply.SetProfilePhotoHeaders {
    public static var names: [String] { ["X-Dropbox-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(requestId: values.requestId)
    }

    public var values: Values { .init(requestId: requestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DropboxContracts1.Account.Reply.SetProfilePhotoHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Dropbox-Request-Id")
        public var requestId: String?

        public init(requestId: String? = nil) {
            self.requestId = requestId
        }
    }
}
