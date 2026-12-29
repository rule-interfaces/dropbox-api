import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileSaveCopyReference: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileSaveCopyReference.Tag

        public init() {
            self.tag = .fileSaveCopyReference
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileSaveCopyReference.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileSaveCopyReference.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileSaveCopyReference {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSaveCopyReference = "file_save_copy_reference"
    }
}
