import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorInsideAppFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorInsideAppFolder.Tag

        public init() {
            self.tag = .insideAppFolder
        }

        private init(tag: Dropbox.SharingSharePathErrorInsideAppFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorInsideAppFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorInsideAppFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insideAppFolder = "inside_app_folder"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorIsPublicFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorIsPublicFolder.Tag

        public init() {
            self.tag = .isPublicFolder
        }

        private init(tag: Dropbox.SharingSharePathErrorIsPublicFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorIsPublicFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorIsPublicFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case isPublicFolder = "is_public_folder"
    }
}
