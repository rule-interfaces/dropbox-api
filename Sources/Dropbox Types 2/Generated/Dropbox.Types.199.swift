import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileTransfersTransferSend: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileTransfersTransferSend.Tag

        public init() {
            self.tag = .fileTransfersTransferSend
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileTransfersTransferSend.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileTransfersTransferSend.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileTransfersTransferSend {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersTransferSend = "file_transfers_transfer_send"
    }
}
