import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSecondaryMailsPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSecondaryMailsPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogSecondaryMailsPolicy
        public var previousValue: Dropbox.TeamLogSecondaryMailsPolicy

        public init(newValue: Dropbox.TeamLogSecondaryMailsPolicy, previousValue: Dropbox.TeamLogSecondaryMailsPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .secondaryMailsPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSecondaryMailsPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogSecondaryMailsPolicy, previousValue: Dropbox.TeamLogSecondaryMailsPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSecondaryMailsPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSecondaryMailsPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secondaryMailsPolicyChangedDetails = "secondary_mails_policy_changed_details"
    }
}
