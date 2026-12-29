import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonUserNotSameTeamAsOwner: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonUserNotSameTeamAsOwner.Tag

        public init() {
            self.tag = .userNotSameTeamAsOwner
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonUserNotSameTeamAsOwner.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonUserNotSameTeamAsOwner.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonUserNotSameTeamAsOwner {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userNotSameTeamAsOwner = "user_not_same_team_as_owner"
    }
}
