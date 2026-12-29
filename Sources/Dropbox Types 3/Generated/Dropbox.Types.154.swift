import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfFbInvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfFbInvite.Tag

        public init() {
            self.tag = .sfFbInvite
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfFbInvite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfFbInvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfFbInvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfFbInvite = "sf_fb_invite"
    }
}
