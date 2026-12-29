import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileTransfersFileAdd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileTransfersFileAdd.Tag

        public init() {
            self.tag = .fileTransfersFileAdd
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileTransfersFileAdd.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileTransfersFileAdd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileTransfersFileAdd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersFileAdd = "file_transfers_file_add"
    }
}
