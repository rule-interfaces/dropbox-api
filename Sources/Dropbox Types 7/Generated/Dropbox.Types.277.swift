import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperOfflineModePolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperOfflineModePolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogPaperOfflineModePolicy
        public var previousValue: Dropbox.TeamLogPaperOfflineModePolicy

        public init(newValue: Dropbox.TeamLogPaperOfflineModePolicy, previousValue: Dropbox.TeamLogPaperOfflineModePolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .paperOfflineModePolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperOfflineModePolicyChangedDetails.Tag, newValue: Dropbox.TeamLogPaperOfflineModePolicy, previousValue: Dropbox.TeamLogPaperOfflineModePolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperOfflineModePolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperOfflineModePolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperOfflineModePolicyChangedDetails = "paper_offline_mode_policy_changed_details"
    }
}
