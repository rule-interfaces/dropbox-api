import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileTransfersPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileTransfersPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogFileTransfersPolicy
        public var previousValue: Dropbox.TeamLogFileTransfersPolicy

        public init(newValue: Dropbox.TeamLogFileTransfersPolicy, previousValue: Dropbox.TeamLogFileTransfersPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .fileTransfersPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileTransfersPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogFileTransfersPolicy, previousValue: Dropbox.TeamLogFileTransfersPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileTransfersPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileTransfersPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersPolicyChangedDetails = "file_transfers_policy_changed_details"
    }
}
