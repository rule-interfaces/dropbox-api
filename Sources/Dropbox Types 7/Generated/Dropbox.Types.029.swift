public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReportsGetStorageReport: Hashable, Sendable, JSON.Coded {
        public var startDate: String
        public var memberStorageMap: [[Dropbox.TeamReportsStorageBucket]]
        public var sharedFolders: [UInt64?]
        public var sharedUsage: [UInt64?]
        public var totalUsage: [UInt64?]
        public var unsharedUsage: [UInt64?]

        public init(startDate: String, memberStorageMap: [[Dropbox.TeamReportsStorageBucket]], sharedFolders: [UInt64?], sharedUsage: [UInt64?], totalUsage: [UInt64?], unsharedUsage: [UInt64?]) {
            self.startDate = startDate
            self.memberStorageMap = memberStorageMap
            self.sharedFolders = sharedFolders
            self.sharedUsage = sharedUsage
            self.totalUsage = totalUsage
            self.unsharedUsage = unsharedUsage
        }
    }
}
