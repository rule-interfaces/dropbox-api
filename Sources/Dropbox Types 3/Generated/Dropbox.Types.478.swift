import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileSaveCopyReference: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileSaveCopyReference.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileSaveCopyReference
        }

        private init(tag: Dropbox.TeamLogEventTypeFileSaveCopyReference.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileSaveCopyReference.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileSaveCopyReference {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSaveCopyReference = "file_save_copy_reference"
    }
}
