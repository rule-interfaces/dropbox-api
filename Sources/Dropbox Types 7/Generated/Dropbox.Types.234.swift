import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsContentDeletionProtectionChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsContentDeletionProtectionChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogContentDeletionProtectionPolicy
        public var newThresholdBytes: UInt64?
        public var previousThresholdBytes: UInt64?
        public var previousValue: Dropbox.TeamLogContentDeletionProtectionPolicy?

        public init(
            newValue: Dropbox.TeamLogContentDeletionProtectionPolicy,
            newThresholdBytes: UInt64? = nil,
            previousThresholdBytes: UInt64? = nil,
            previousValue: Dropbox.TeamLogContentDeletionProtectionPolicy? = nil
        ) {
            self.newValue = newValue
            self.newThresholdBytes = newThresholdBytes
            self.previousThresholdBytes = previousThresholdBytes
            self.previousValue = previousValue
            self.tag = .contentDeletionProtectionChangePolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsContentDeletionProtectionChangePolicyDetails.Tag,
            newValue: Dropbox.TeamLogContentDeletionProtectionPolicy,
            newThresholdBytes: UInt64?,
            previousThresholdBytes: UInt64?,
            previousValue: Dropbox.TeamLogContentDeletionProtectionPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.newThresholdBytes = newThresholdBytes
            self.previousThresholdBytes = previousThresholdBytes
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsContentDeletionProtectionChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsContentDeletionProtectionChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentDeletionProtectionChangePolicyDetails = "content_deletion_protection_change_policy_details"
    }
}
