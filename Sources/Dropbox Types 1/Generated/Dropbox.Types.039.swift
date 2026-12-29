public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFolderSharingInfo: Hashable, Sendable, JSON.Coded {
        public var readOnly: Bool
        public var noAccess: Bool?
        public var parentSharedFolderId: String?
        public var sharedFolderId: String?
        public var traverseOnly: Bool?

        public init(readOnly: Bool, noAccess: Bool? = nil, parentSharedFolderId: String? = nil, sharedFolderId: String? = nil, traverseOnly: Bool? = nil) {
            self.readOnly = readOnly
            self.noAccess = noAccess
            self.parentSharedFolderId = parentSharedFolderId
            self.sharedFolderId = sharedFolderId
            self.traverseOnly = traverseOnly
        }
    }
}
