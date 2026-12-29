import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSmartSyncNotOptOutDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSmartSyncNotOptOutDetails.Tag
        public var newValue: Dropbox.TeamLogSmartSyncOptOutPolicy
        public var previousValue: Dropbox.TeamLogSmartSyncOptOutPolicy

        public init(newValue: Dropbox.TeamLogSmartSyncOptOutPolicy, previousValue: Dropbox.TeamLogSmartSyncOptOutPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .smartSyncNotOptOutDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSmartSyncNotOptOutDetails.Tag, newValue: Dropbox.TeamLogSmartSyncOptOutPolicy, previousValue: Dropbox.TeamLogSmartSyncOptOutPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSmartSyncNotOptOutDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSmartSyncNotOptOutDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartSyncNotOptOutDetails = "smart_sync_not_opt_out_details"
    }
}
