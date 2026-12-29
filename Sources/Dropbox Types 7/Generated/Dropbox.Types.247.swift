import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsExtendedVersionHistoryChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsExtendedVersionHistoryChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogExtendedVersionHistoryPolicy
        public var previousValue: Dropbox.TeamLogExtendedVersionHistoryPolicy?

        public init(newValue: Dropbox.TeamLogExtendedVersionHistoryPolicy, previousValue: Dropbox.TeamLogExtendedVersionHistoryPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .extendedVersionHistoryChangePolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsExtendedVersionHistoryChangePolicyDetails.Tag,
            newValue: Dropbox.TeamLogExtendedVersionHistoryPolicy,
            previousValue: Dropbox.TeamLogExtendedVersionHistoryPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsExtendedVersionHistoryChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsExtendedVersionHistoryChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case extendedVersionHistoryChangePolicyDetails = "extended_version_history_change_policy_details"
    }
}
