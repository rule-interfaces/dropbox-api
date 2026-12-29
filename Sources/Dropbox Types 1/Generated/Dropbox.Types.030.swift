public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileSharingInfo: Hashable, Sendable, JSON.Coded {
        public var readOnly: Bool
        public var parentSharedFolderId: String
        public var modifiedBy: String?

        public init(readOnly: Bool, parentSharedFolderId: String, modifiedBy: String? = nil) {
            self.readOnly = readOnly
            self.parentSharedFolderId = parentSharedFolderId
            self.modifiedBy = modifiedBy
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSymlinkInfo: Hashable, Sendable, JSON.Coded {
        public var target: String

        public init(target: String) {
            self.target = target
        }
    }
}
