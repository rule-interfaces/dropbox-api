import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonRestrictedByTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonRestrictedByTeam.Tag

        public init() {
            self.tag = .restrictedByTeam
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonRestrictedByTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonRestrictedByTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonRestrictedByTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restrictedByTeam = "restricted_by_team"
    }
}
