public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingUserFileMembershipInfo: Hashable, Sendable, JSON.Coded {
        public var accessType: Dropbox.SharingAccessLevel
        public var user: Dropbox.SharingUserInfo
        public var inheritedAccessType: Dropbox.SharingAccessLevel?
        public var initials: String?
        public var isInherited: Bool?
        public var permissions: [Dropbox.SharingMemberPermission]?
        public var platformType: Dropbox.SeenStatePlatformType?
        public var timeLastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accessType: Dropbox.SharingAccessLevel,
            user: Dropbox.SharingUserInfo,
            inheritedAccessType: Dropbox.SharingAccessLevel? = nil,
            initials: String? = nil,
            isInherited: Bool? = nil,
            permissions: [Dropbox.SharingMemberPermission]? = nil,
            platformType: Dropbox.SeenStatePlatformType? = nil,
            timeLastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accessType = accessType
            self.user = user
            self.inheritedAccessType = inheritedAccessType
            self.initials = initials
            self.isInherited = isInherited
            self.permissions = permissions
            self.platformType = platformType
            self.timeLastSeen = timeLastSeen
        }
    }
}
