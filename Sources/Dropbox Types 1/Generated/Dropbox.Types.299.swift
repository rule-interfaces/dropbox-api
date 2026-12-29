import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileMemberActionErrorNoPermission: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileMemberActionErrorNoPermission.Tag

        public init() {
            self.tag = .noPermission
        }

        private init(tag: Dropbox.SharingFileMemberActionErrorNoPermission.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileMemberActionErrorNoPermission.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileMemberActionErrorNoPermission {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noPermission = "no_permission"
    }
}
