import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMicrosoftOfficeAddinChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMicrosoftOfficeAddinChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogMicrosoftOfficeAddinPolicy
        public var previousValue: Dropbox.TeamLogMicrosoftOfficeAddinPolicy?

        public init(newValue: Dropbox.TeamLogMicrosoftOfficeAddinPolicy, previousValue: Dropbox.TeamLogMicrosoftOfficeAddinPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .microsoftOfficeAddinChangePolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsMicrosoftOfficeAddinChangePolicyDetails.Tag,
            newValue: Dropbox.TeamLogMicrosoftOfficeAddinPolicy,
            previousValue: Dropbox.TeamLogMicrosoftOfficeAddinPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMicrosoftOfficeAddinChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMicrosoftOfficeAddinChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case microsoftOfficeAddinChangePolicyDetails = "microsoft_office_addin_change_policy_details"
    }
}
