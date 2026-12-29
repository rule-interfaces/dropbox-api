import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesRolloutMethodUnlinkAll: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesRolloutMethodUnlinkAll.Tag

        public init() {
            self.tag = .unlinkAll
        }

        private init(tag: Dropbox.TeamPoliciesRolloutMethodUnlinkAll.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesRolloutMethodUnlinkAll.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesRolloutMethodUnlinkAll {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unlinkAll = "unlink_all"
    }
}
