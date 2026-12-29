import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileTransfersTransferViewDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileTransfersTransferViewDetails.Tag
        public var fileTransferId: String

        public init(fileTransferId: String) {
            self.fileTransferId = fileTransferId
            self.tag = .fileTransfersTransferViewDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileTransfersTransferViewDetails.Tag, fileTransferId: String) {
            self.tag = tag
            self.fileTransferId = fileTransferId
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileTransfersTransferViewDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileTransfersTransferViewDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersTransferViewDetails = "file_transfers_transfer_view_details"
    }
}
