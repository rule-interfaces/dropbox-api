import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileTransfersTransferDownload: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileTransfersTransferDownload.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileTransfersTransferDownload
        }

        private init(tag: Dropbox.TeamLogEventTypeFileTransfersTransferDownload.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileTransfersTransferDownload.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileTransfersTransferDownload {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersTransferDownload = "file_transfers_transfer_download"
    }
}
