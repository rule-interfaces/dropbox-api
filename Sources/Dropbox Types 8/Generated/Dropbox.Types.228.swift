import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorEntryRelocationError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorEntryRelocationError.Tag
        public var relocationError: Dropbox.FilesRelocationError

        public init(relocationError: Dropbox.FilesRelocationError) {
            self.relocationError = relocationError
            self.tag = .relocationError
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorEntryRelocationError.Tag, relocationError: Dropbox.FilesRelocationError) {
            self.tag = tag
            self.relocationError = relocationError
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorEntryRelocationError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorEntryRelocationError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case relocationError = "relocation_error"
    }
}
