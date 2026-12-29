import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesRolloutMethodUnlinkMostInactive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesRolloutMethodUnlinkMostInactive.Tag

        public init() {
            self.tag = .unlinkMostInactive
        }

        private init(tag: Dropbox.TeamPoliciesRolloutMethodUnlinkMostInactive.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesRolloutMethodUnlinkMostInactive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesRolloutMethodUnlinkMostInactive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unlinkMostInactive = "unlink_most_inactive"
    }
}
