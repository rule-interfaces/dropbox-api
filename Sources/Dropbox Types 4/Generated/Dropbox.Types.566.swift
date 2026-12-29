import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTfaConfigurationAuthenticator: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTfaConfigurationAuthenticator.Tag

        public init() {
            self.tag = .authenticator
        }

        private init(tag: Dropbox.TeamLogTfaConfigurationAuthenticator.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTfaConfigurationAuthenticator.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTfaConfigurationAuthenticator {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticator
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTfaConfigurationDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTfaConfigurationDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogTfaConfigurationDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTfaConfigurationDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTfaConfigurationDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
