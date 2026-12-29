import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesMoveIntoVaultErrorIsSharedFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesMoveIntoVaultErrorIsSharedFolder.Tag

        public init() {
            self.tag = .isSharedFolder
        }

        private init(tag: Dropbox.FilesMoveIntoVaultErrorIsSharedFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesMoveIntoVaultErrorIsSharedFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesMoveIntoVaultErrorIsSharedFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case isSharedFolder = "is_shared_folder"
    }
}
