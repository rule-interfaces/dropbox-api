import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExtendedVersionHistoryPolicyImplicitlyUnlimited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyUnlimited.Tag

        public init() {
            self.tag = .implicitlyUnlimited
        }

        private init(tag: Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyUnlimited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyUnlimited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyUnlimited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case implicitlyUnlimited = "implicitly_unlimited"
    }
}
