import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRemoveMemberJobStatusFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRemoveMemberJobStatusFailed.Tag
        public var failed: Dropbox.SharingRemoveFolderMemberError

        public init(failed: Dropbox.SharingRemoveFolderMemberError) {
            self.failed = failed
            self.tag = .failed
        }

        private init(tag: Dropbox.SharingRemoveMemberJobStatusFailed.Tag, failed: Dropbox.SharingRemoveFolderMemberError) {
            self.tag = tag
            self.failed = failed
        }
    }
}

extension Dropbox.SharingRemoveMemberJobStatusFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRemoveMemberJobStatusFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}
