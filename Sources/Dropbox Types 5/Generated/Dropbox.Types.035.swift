import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReportsGetActivityReport: Hashable, Sendable, JSON.Coded {
        public var startDate: String
        @Named("active_shared_folders_1_day")
        public var activeSharedFolders1Day: [UInt64?]
        @Named("active_shared_folders_28_day")
        public var activeSharedFolders28Day: [UInt64?]
        @Named("active_shared_folders_7_day")
        public var activeSharedFolders7Day: [UInt64?]
        @Named("active_users_1_day")
        public var activeUsers1Day: [UInt64?]
        @Named("active_users_28_day")
        public var activeUsers28Day: [UInt64?]
        @Named("active_users_7_day")
        public var activeUsers7Day: [UInt64?]
        public var adds: [UInt64?]
        public var deletes: [UInt64?]
        public var edits: [UInt64?]
        public var sharedLinksCreated: [UInt64?]
        public var sharedLinksViewedByNotLoggedIn: [UInt64?]
        public var sharedLinksViewedByOutsideUser: [UInt64?]
        public var sharedLinksViewedByTeam: [UInt64?]
        public var sharedLinksViewedTotal: [UInt64?]

        public init(
            startDate: String,
            activeSharedFolders1Day: [UInt64?],
            activeSharedFolders28Day: [UInt64?],
            activeSharedFolders7Day: [UInt64?],
            activeUsers1Day: [UInt64?],
            activeUsers28Day: [UInt64?],
            activeUsers7Day: [UInt64?],
            adds: [UInt64?],
            deletes: [UInt64?],
            edits: [UInt64?],
            sharedLinksCreated: [UInt64?],
            sharedLinksViewedByNotLoggedIn: [UInt64?],
            sharedLinksViewedByOutsideUser: [UInt64?],
            sharedLinksViewedByTeam: [UInt64?],
            sharedLinksViewedTotal: [UInt64?]
        ) {
            self.startDate = startDate
            self.activeSharedFolders1Day = activeSharedFolders1Day
            self.activeSharedFolders28Day = activeSharedFolders28Day
            self.activeSharedFolders7Day = activeSharedFolders7Day
            self.activeUsers1Day = activeUsers1Day
            self.activeUsers28Day = activeUsers28Day
            self.activeUsers7Day = activeUsers7Day
            self.adds = adds
            self.deletes = deletes
            self.edits = edits
            self.sharedLinksCreated = sharedLinksCreated
            self.sharedLinksViewedByNotLoggedIn = sharedLinksViewedByNotLoggedIn
            self.sharedLinksViewedByOutsideUser = sharedLinksViewedByOutsideUser
            self.sharedLinksViewedByTeam = sharedLinksViewedByTeam
            self.sharedLinksViewedTotal = sharedLinksViewedTotal
        }
    }
}
