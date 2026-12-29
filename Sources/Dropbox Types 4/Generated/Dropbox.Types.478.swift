import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExtendedVersionHistoryPolicyExplicitlyLimited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExtendedVersionHistoryPolicyExplicitlyLimited.Tag

        public init() {
            self.tag = .explicitlyLimited
        }

        private init(tag: Dropbox.TeamLogExtendedVersionHistoryPolicyExplicitlyLimited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExtendedVersionHistoryPolicyExplicitlyLimited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExtendedVersionHistoryPolicyExplicitlyLimited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case explicitlyLimited = "explicitly_limited"
    }
}
