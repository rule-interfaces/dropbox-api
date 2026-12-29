import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgLoginFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgLoginFail.Tag

        public init() {
            self.tag = .loginFail
        }

        private init(tag: Dropbox.TeamLogEventTypeArgLoginFail.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgLoginFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgLoginFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loginFail = "login_fail"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgLoginSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgLoginSuccess.Tag

        public init() {
            self.tag = .loginSuccess
        }

        private init(tag: Dropbox.TeamLogEventTypeArgLoginSuccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgLoginSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgLoginSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loginSuccess = "login_success"
    }
}
