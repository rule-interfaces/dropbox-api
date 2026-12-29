import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileTransfersTransferView: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileTransfersTransferView.Tag

        public init() {
            self.tag = .fileTransfersTransferView
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileTransfersTransferView.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileTransfersTransferView.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileTransfersTransferView {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersTransferView = "file_transfers_transfer_view"
    }
}
