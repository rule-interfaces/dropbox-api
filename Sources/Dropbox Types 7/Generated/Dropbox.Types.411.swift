import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesWriteErrorConflict: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteErrorConflict.Tag
        public var conflict: Dropbox.FilesWriteConflictError

        public init(conflict: Dropbox.FilesWriteConflictError) {
            self.conflict = conflict
            self.tag = .conflict
        }

        private init(tag: Dropbox.FilesWriteErrorConflict.Tag, conflict: Dropbox.FilesWriteConflictError) {
            self.tag = tag
            self.conflict = conflict
        }
    }
}

extension Dropbox.FilesWriteErrorConflict.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteErrorConflict {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conflict
    }
}
