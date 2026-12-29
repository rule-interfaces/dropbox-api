import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileTransfersTransferDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileTransfersTransferDelete.Tag

        public init() {
            self.tag = .fileTransfersTransferDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileTransfersTransferDelete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileTransfersTransferDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileTransfersTransferDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersTransferDelete = "file_transfers_transfer_delete"
    }
}
