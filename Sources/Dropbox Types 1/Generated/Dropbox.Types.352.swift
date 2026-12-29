import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsContentAdministrationPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsContentAdministrationPolicyChangedDetails.Tag
        public var newValue: String
        public var previousValue: String

        public init(newValue: String, previousValue: String) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .contentAdministrationPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsContentAdministrationPolicyChangedDetails.Tag, newValue: String, previousValue: String) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsContentAdministrationPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsContentAdministrationPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentAdministrationPolicyChangedDetails = "content_administration_policy_changed_details"
    }
}
