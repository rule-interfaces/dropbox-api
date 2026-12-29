import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupJoinPolicyUpdatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupJoinPolicyUpdatedDetails.Tag
        public var isCompanyManaged: Bool?
        public var joinPolicy: Dropbox.TeamLogGroupJoinPolicy?

        public init(isCompanyManaged: Bool? = nil, joinPolicy: Dropbox.TeamLogGroupJoinPolicy? = nil) {
            self.isCompanyManaged = isCompanyManaged
            self.joinPolicy = joinPolicy
            self.tag = .groupJoinPolicyUpdatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGroupJoinPolicyUpdatedDetails.Tag, isCompanyManaged: Bool?, joinPolicy: Dropbox.TeamLogGroupJoinPolicy?) {
            self.tag = tag
            self.isCompanyManaged = isCompanyManaged
            self.joinPolicy = joinPolicy
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupJoinPolicyUpdatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupJoinPolicyUpdatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupJoinPolicyUpdatedDetails = "group_join_policy_updated_details"
    }
}
