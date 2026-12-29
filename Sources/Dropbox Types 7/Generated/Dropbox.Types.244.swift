import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEmailIngestPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEmailIngestPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogEmailIngestPolicy
        public var previousValue: Dropbox.TeamLogEmailIngestPolicy

        public init(newValue: Dropbox.TeamLogEmailIngestPolicy, previousValue: Dropbox.TeamLogEmailIngestPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .emailIngestPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEmailIngestPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogEmailIngestPolicy, previousValue: Dropbox.TeamLogEmailIngestPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsEmailIngestPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEmailIngestPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailIngestPolicyChangedDetails = "email_ingest_policy_changed_details"
    }
}
