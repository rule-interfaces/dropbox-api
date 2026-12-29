import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileMemberActionErrorNoExplicitAccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileMemberActionErrorNoExplicitAccess.Tag
        public var accessDetails: [Dropbox.SharingParentFolderAccessInfo]?
        public var accessLevel: Dropbox.SharingAccessLevel?
        public var warning: String?

        public init(accessDetails: [Dropbox.SharingParentFolderAccessInfo]? = nil, accessLevel: Dropbox.SharingAccessLevel? = nil, warning: String? = nil) {
            self.accessDetails = accessDetails
            self.accessLevel = accessLevel
            self.warning = warning
            self.tag = .noExplicitAccess
        }

        private init(
            tag: Dropbox.SharingFileMemberActionErrorNoExplicitAccess.Tag,
            accessDetails: [Dropbox.SharingParentFolderAccessInfo]?,
            accessLevel: Dropbox.SharingAccessLevel?,
            warning: String?
        ) {
            self.tag = tag
            self.accessDetails = accessDetails
            self.accessLevel = accessLevel
            self.warning = warning
        }
    }
}

extension Dropbox.SharingFileMemberActionErrorNoExplicitAccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileMemberActionErrorNoExplicitAccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noExplicitAccess = "no_explicit_access"
    }
}
