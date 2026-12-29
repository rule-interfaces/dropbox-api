import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileTransfersTransferSend: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileTransfersTransferSend.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileTransfersTransferSend
        }

        private init(tag: Dropbox.TeamLogEventTypeFileTransfersTransferSend.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileTransfersTransferSend.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileTransfersTransferSend {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersTransferSend = "file_transfers_transfer_send"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileTransfersTransferView: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileTransfersTransferView.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileTransfersTransferView
        }

        private init(tag: Dropbox.TeamLogEventTypeFileTransfersTransferView.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileTransfersTransferView.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileTransfersTransferView {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersTransferView = "file_transfers_transfer_view"
    }
}
