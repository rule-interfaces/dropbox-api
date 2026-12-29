import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileTransfersTransferDownloadDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileTransfersTransferDownloadDetails.Tag
        public var fileTransferId: String

        public init(fileTransferId: String) {
            self.fileTransferId = fileTransferId
            self.tag = .fileTransfersTransferDownloadDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileTransfersTransferDownloadDetails.Tag, fileTransferId: String) {
            self.tag = tag
            self.fileTransferId = fileTransferId
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileTransfersTransferDownloadDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileTransfersTransferDownloadDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersTransferDownloadDetails = "file_transfers_transfer_download_details"
    }
}
