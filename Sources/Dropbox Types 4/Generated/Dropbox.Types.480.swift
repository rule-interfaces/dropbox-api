import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExtendedVersionHistoryPolicyImplicitlyLimited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyLimited.Tag

        public init() {
            self.tag = .implicitlyLimited
        }

        private init(tag: Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyLimited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyLimited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyLimited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case implicitlyLimited = "implicitly_limited"
    }
}
