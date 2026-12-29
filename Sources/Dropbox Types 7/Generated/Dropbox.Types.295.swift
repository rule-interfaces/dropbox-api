import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharingChangeMemberPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharingChangeMemberPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogSharingMemberPolicy
        public var previousValue: Dropbox.TeamLogSharingMemberPolicy?

        public init(newValue: Dropbox.TeamLogSharingMemberPolicy, previousValue: Dropbox.TeamLogSharingMemberPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharingChangeMemberPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharingChangeMemberPolicyDetails.Tag, newValue: Dropbox.TeamLogSharingMemberPolicy, previousValue: Dropbox.TeamLogSharingMemberPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharingChangeMemberPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharingChangeMemberPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeMemberPolicyDetails = "sharing_change_member_policy_details"
    }
}
