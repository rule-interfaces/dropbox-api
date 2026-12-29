import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingShareFolderErrorNoPermission: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingShareFolderErrorNoPermission.Tag

        public init() {
            self.tag = .noPermission
        }

        private init(tag: Dropbox.SharingShareFolderErrorNoPermission.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingShareFolderErrorNoPermission.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingShareFolderErrorNoPermission {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPermission = "no_permission"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAudienceExceptionContentInfo: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
