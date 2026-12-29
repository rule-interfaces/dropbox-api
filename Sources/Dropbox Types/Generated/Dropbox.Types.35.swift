import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingShareFolderJobStatusFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingShareFolderJobStatusFailed.Tag
        public var failed: Dropbox.SharingShareFolderError

        public init(failed: Dropbox.SharingShareFolderError) {
            self.failed = failed
            self.tag = .failed
        }

        private init(tag: Dropbox.SharingShareFolderJobStatusFailed.Tag, failed: Dropbox.SharingShareFolderError) {
            self.tag = tag
            self.failed = failed
        }
    }
}

extension Dropbox.SharingShareFolderJobStatusFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingShareFolderJobStatusFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}
