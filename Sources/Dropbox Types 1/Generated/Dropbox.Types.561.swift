import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogContentPermanentDeletePolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogContentPermanentDeletePolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogContentPermanentDeletePolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogContentPermanentDeletePolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogContentPermanentDeletePolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEnforceLinkPasswordPolicyOptional: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEnforceLinkPasswordPolicyOptional.Tag

        public init() {
            self.tag = .optional
        }

        private init(tag: Dropbox.TeamLogEnforceLinkPasswordPolicyOptional.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEnforceLinkPasswordPolicyOptional.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEnforceLinkPasswordPolicyOptional {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optional
    }
}
