public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingListFoldersArgs: Hashable, Sendable, JSON.Coded {
        public var actions: [Dropbox.SharingFolderActionRequest]?
        public var limit: UInt32?

        public init(actions: [Dropbox.SharingFolderActionRequest]? = nil, limit: UInt32? = nil) {
            self.actions = actions
            self.limit = limit
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingListFilesArg: Hashable, Sendable, JSON.Coded {
        public var actions: [Dropbox.SharingFileActionRequest]?
        public var limit: UInt32?

        public init(actions: [Dropbox.SharingFileActionRequest]? = nil, limit: UInt32? = nil) {
            self.actions = actions
            self.limit = limit
        }
    }
}
