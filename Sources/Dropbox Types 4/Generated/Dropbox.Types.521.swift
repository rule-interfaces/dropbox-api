import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPasskeyLoginPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPasskeyLoginPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogPasskeyLoginPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPasskeyLoginPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPasskeyLoginPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPasskeyLoginPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPasskeyLoginPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogPasskeyLoginPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPasskeyLoginPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPasskeyLoginPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
