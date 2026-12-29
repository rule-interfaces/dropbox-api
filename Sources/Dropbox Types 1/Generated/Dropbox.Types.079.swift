import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionChangeOptions: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionChangeOptions.Tag

        public init() {
            self.tag = .changeOptions
        }

        private init(tag: Dropbox.SharingFolderActionChangeOptions.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionChangeOptions.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionChangeOptions {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changeOptions = "change_options"
    }
}
