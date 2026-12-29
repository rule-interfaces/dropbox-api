import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonUserNotOnTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonUserNotOnTeam.Tag

        public init() {
            self.tag = .userNotOnTeam
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonUserNotOnTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonUserNotOnTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonUserNotOnTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userNotOnTeam = "user_not_on_team"
    }
}
