import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSmartSyncOptOutDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSmartSyncOptOutDetails.Tag
        public var newValue: Dropbox.TeamLogSmartSyncOptOutPolicy
        public var previousValue: Dropbox.TeamLogSmartSyncOptOutPolicy

        public init(newValue: Dropbox.TeamLogSmartSyncOptOutPolicy, previousValue: Dropbox.TeamLogSmartSyncOptOutPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .smartSyncOptOutDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSmartSyncOptOutDetails.Tag, newValue: Dropbox.TeamLogSmartSyncOptOutPolicy, previousValue: Dropbox.TeamLogSmartSyncOptOutPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSmartSyncOptOutDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSmartSyncOptOutDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartSyncOptOutDetails = "smart_sync_opt_out_details"
    }
}
