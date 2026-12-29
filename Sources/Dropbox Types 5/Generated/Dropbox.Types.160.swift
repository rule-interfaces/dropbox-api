import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRevokeDeviceSessionErrorMemberNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamRevokeDeviceSessionErrorMemberNotFound.Tag

        public init() {
            self.tag = .memberNotFound
        }

        private init(tag: Dropbox.TeamRevokeDeviceSessionErrorMemberNotFound.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamRevokeDeviceSessionErrorMemberNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamRevokeDeviceSessionErrorMemberNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberNotFound = "member_not_found"
    }
}
