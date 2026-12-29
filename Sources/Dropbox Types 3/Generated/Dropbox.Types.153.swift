import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfExternalInviteWarn: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfExternalInviteWarn.Tag

        public init() {
            self.tag = .sfExternalInviteWarn
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfExternalInviteWarn.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfExternalInviteWarn.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfExternalInviteWarn {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfExternalInviteWarn = "sf_external_invite_warn"
    }
}
