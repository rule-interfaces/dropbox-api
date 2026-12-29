import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileTransfersFileAdd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileTransfersFileAdd.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileTransfersFileAdd
        }

        private init(tag: Dropbox.TeamLogEventTypeFileTransfersFileAdd.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileTransfersFileAdd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileTransfersFileAdd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersFileAdd = "file_transfers_file_add"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileTransfersTransferDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileTransfersTransferDelete.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileTransfersTransferDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeFileTransfersTransferDelete.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileTransfersTransferDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileTransfersTransferDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersTransferDelete = "file_transfers_transfer_delete"
    }
}
