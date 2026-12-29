import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileTransfersTransferSendDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileTransfersTransferSendDetails.Tag
        public var fileTransferId: String

        public init(fileTransferId: String) {
            self.fileTransferId = fileTransferId
            self.tag = .fileTransfersTransferSendDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileTransfersTransferSendDetails.Tag, fileTransferId: String) {
            self.tag = tag
            self.fileTransferId = fileTransferId
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileTransfersTransferSendDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileTransfersTransferSendDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersTransferSendDetails = "file_transfers_transfer_send_details"
    }
}
