import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSharedFolderJoinPolicyFromAnyone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSharedFolderJoinPolicyFromAnyone.Tag

        public init() {
            self.tag = .fromAnyone
        }

        private init(tag: Dropbox.TeamPoliciesSharedFolderJoinPolicyFromAnyone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSharedFolderJoinPolicyFromAnyone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSharedFolderJoinPolicyFromAnyone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fromAnyone = "from_anyone"
    }
}
