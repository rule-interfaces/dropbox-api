import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharingFileAccessErrorInsidePublicFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharingFileAccessErrorInsidePublicFolder.Tag

        public init() {
            self.tag = .insidePublicFolder
        }

        private init(tag: Dropbox.SharingSharingFileAccessErrorInsidePublicFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharingFileAccessErrorInsidePublicFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharingFileAccessErrorInsidePublicFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insidePublicFolder = "inside_public_folder"
    }
}
