import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperDocChangeSharingPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperDocChangeSharingPolicyDetails.Tag
        public var eventUuid: String
        public var publicSharingPolicy: String?
        public var teamSharingPolicy: String?

        public init(eventUuid: String, publicSharingPolicy: String? = nil, teamSharingPolicy: String? = nil) {
            self.eventUuid = eventUuid
            self.publicSharingPolicy = publicSharingPolicy
            self.teamSharingPolicy = teamSharingPolicy
            self.tag = .paperDocChangeSharingPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperDocChangeSharingPolicyDetails.Tag, eventUuid: String, publicSharingPolicy: String?, teamSharingPolicy: String?) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.publicSharingPolicy = publicSharingPolicy
            self.teamSharingPolicy = teamSharingPolicy
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperDocChangeSharingPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperDocChangeSharingPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocChangeSharingPolicyDetails = "paper_doc_change_sharing_policy_details"
    }
}
