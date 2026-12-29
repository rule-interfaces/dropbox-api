import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorInsidePublicFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorInsidePublicFolder.Tag

        public init() {
            self.tag = .insidePublicFolder
        }

        private init(tag: Dropbox.SharingSharePathErrorInsidePublicFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorInsidePublicFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorInsidePublicFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insidePublicFolder = "inside_public_folder"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorInvalidPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorInvalidPath.Tag

        public init() {
            self.tag = .invalidPath
        }

        private init(tag: Dropbox.SharingSharePathErrorInvalidPath.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorInvalidPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorInvalidPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidPath = "invalid_path"
    }
}
