import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperChangeMemberPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperChangeMemberPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogPaperMemberPolicy
        public var previousValue: Dropbox.TeamLogPaperMemberPolicy?

        public init(newValue: Dropbox.TeamLogPaperMemberPolicy, previousValue: Dropbox.TeamLogPaperMemberPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .paperChangeMemberPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperChangeMemberPolicyDetails.Tag, newValue: Dropbox.TeamLogPaperMemberPolicy, previousValue: Dropbox.TeamLogPaperMemberPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperChangeMemberPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperChangeMemberPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangeMemberPolicyDetails = "paper_change_member_policy_details"
    }
}
