import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedFolderMemberErrorNotAMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedFolderMemberErrorNotAMember.Tag

        public init() {
            self.tag = .notAMember
        }

        private init(tag: Dropbox.SharingSharedFolderMemberErrorNotAMember.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedFolderMemberErrorNotAMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedFolderMemberErrorNotAMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notAMember = "not_a_member"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorIsFile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorIsFile.Tag

        public init() {
            self.tag = .isFile
        }

        private init(tag: Dropbox.SharingSharePathErrorIsFile.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorIsFile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorIsFile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case isFile = "is_file"
    }
}
