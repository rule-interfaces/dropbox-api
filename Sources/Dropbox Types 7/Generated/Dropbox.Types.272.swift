import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperChangeMemberLinkPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperChangeMemberLinkPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogPaperMemberPolicy

        public init(newValue: Dropbox.TeamLogPaperMemberPolicy) {
            self.newValue = newValue
            self.tag = .paperChangeMemberLinkPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperChangeMemberLinkPolicyDetails.Tag, newValue: Dropbox.TeamLogPaperMemberPolicy) {
            self.tag = tag
            self.newValue = newValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperChangeMemberLinkPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperChangeMemberLinkPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperChangeMemberLinkPolicyDetails = "paper_change_member_link_policy_details"
    }
}
