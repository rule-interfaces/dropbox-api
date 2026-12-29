import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberRequestsChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberRequestsChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogMemberRequestsPolicy
        public var previousValue: Dropbox.TeamLogMemberRequestsPolicy?

        public init(newValue: Dropbox.TeamLogMemberRequestsPolicy, previousValue: Dropbox.TeamLogMemberRequestsPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .memberRequestsChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberRequestsChangePolicyDetails.Tag, newValue: Dropbox.TeamLogMemberRequestsPolicy, previousValue: Dropbox.TeamLogMemberRequestsPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberRequestsChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberRequestsChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberRequestsChangePolicyDetails = "member_requests_change_policy_details"
    }
}
