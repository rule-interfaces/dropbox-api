import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileGetCopyReference: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileGetCopyReference.Tag

        public init() {
            self.tag = .fileGetCopyReference
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileGetCopyReference.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileGetCopyReference.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileGetCopyReference {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileGetCopyReference = "file_get_copy_reference"
    }
}
