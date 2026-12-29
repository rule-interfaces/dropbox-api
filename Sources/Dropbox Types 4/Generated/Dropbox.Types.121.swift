import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSfExternalInviteWarn: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSfExternalInviteWarn.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sfExternalInviteWarn
        }

        private init(tag: Dropbox.TeamLogEventTypeSfExternalInviteWarn.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSfExternalInviteWarn.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSfExternalInviteWarn {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfExternalInviteWarn = "sf_external_invite_warn"
    }
}
