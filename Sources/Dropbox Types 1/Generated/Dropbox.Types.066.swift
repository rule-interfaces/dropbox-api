import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPendingUploadModeFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPendingUploadModeFolder.Tag

        public init() {
            self.tag = .folder
        }

        private init(tag: Dropbox.SharingPendingUploadModeFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPendingUploadModeFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPendingUploadModeFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}
