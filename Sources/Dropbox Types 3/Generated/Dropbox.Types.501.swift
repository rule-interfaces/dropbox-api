import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeLoginFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeLoginFail.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .loginFail
        }

        private init(tag: Dropbox.TeamLogEventTypeLoginFail.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeLoginFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeLoginFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loginFail = "login_fail"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeLoginSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeLoginSuccess.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .loginSuccess
        }

        private init(tag: Dropbox.TeamLogEventTypeLoginSuccess.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeLoginSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeLoginSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loginSuccess = "login_success"
    }
}
