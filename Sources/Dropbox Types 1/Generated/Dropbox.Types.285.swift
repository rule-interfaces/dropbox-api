import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonOwnerNotOnTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonOwnerNotOnTeam.Tag

        public init() {
            self.tag = .ownerNotOnTeam
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonOwnerNotOnTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonOwnerNotOnTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonOwnerNotOnTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownerNotOnTeam = "owner_not_on_team"
    }
}
