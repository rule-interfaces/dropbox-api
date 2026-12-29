import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct FilesWriteModeUpdate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesWriteModeUpdate.Tag
        public var update: String?

        public init(update: String? = nil) {
            self.update = update
            self.tag = .update
        }

        private init(tag: Dropbox.FilesWriteModeUpdate.Tag, update: String?) {
            self.tag = tag
            self.update = update
        }
    }
}

extension Dropbox.FilesWriteModeUpdate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesWriteModeUpdate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update
    }
}
