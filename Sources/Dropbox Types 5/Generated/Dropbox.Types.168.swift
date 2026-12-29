import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamMemberStatusRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamMemberStatusRemoved.Tag
        public var isDisconnected: Bool
        public var isRecoverable: Bool

        public init(isDisconnected: Bool, isRecoverable: Bool) {
            self.isDisconnected = isDisconnected
            self.isRecoverable = isRecoverable
            self.tag = .removed
        }

        private init(tag: Dropbox.TeamTeamMemberStatusRemoved.Tag, isDisconnected: Bool, isRecoverable: Bool) {
            self.tag = tag
            self.isDisconnected = isDisconnected
            self.isRecoverable = isRecoverable
        }
    }
}

extension Dropbox.TeamTeamMemberStatusRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamMemberStatusRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case removed
    }
}
