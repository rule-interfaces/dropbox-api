public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingUserMembershipInfo: Hashable, Sendable, JSON.Coded {
        public var accessType: Dropbox.SharingAccessLevel
        public var user: Dropbox.SharingUserInfo
        public var inheritedAccessType: Dropbox.SharingAccessLevel?
        public var initials: String?
        public var isInherited: Bool?
        public var permissions: [Dropbox.SharingMemberPermission]?

        public init(
            accessType: Dropbox.SharingAccessLevel,
            user: Dropbox.SharingUserInfo,
            inheritedAccessType: Dropbox.SharingAccessLevel? = nil,
            initials: String? = nil,
            isInherited: Bool? = nil,
            permissions: [Dropbox.SharingMemberPermission]? = nil
        ) {
            self.accessType = accessType
            self.user = user
            self.inheritedAccessType = inheritedAccessType
            self.initials = initials
            self.isInherited = isInherited
            self.permissions = permissions
        }
    }
}
