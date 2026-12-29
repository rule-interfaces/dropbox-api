import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperOfflineModePolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperOfflineModePolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogPaperOfflineModePolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperOfflineModePolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperOfflineModePolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPasskeyLoginPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPasskeyLoginPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogPasskeyLoginPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPasskeyLoginPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPasskeyLoginPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
