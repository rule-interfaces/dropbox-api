import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFlexibleFileNamesPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFlexibleFileNamesPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogFlexibleFileNamesPolicy
        public var previousValue: Dropbox.TeamLogFlexibleFileNamesPolicy?

        public init(newValue: Dropbox.TeamLogFlexibleFileNamesPolicy, previousValue: Dropbox.TeamLogFlexibleFileNamesPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .flexibleFileNamesPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsFlexibleFileNamesPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogFlexibleFileNamesPolicy,
            previousValue: Dropbox.TeamLogFlexibleFileNamesPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsFlexibleFileNamesPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFlexibleFileNamesPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flexibleFileNamesPolicyChangedDetails = "flexible_file_names_policy_changed_details"
    }
}
