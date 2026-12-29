import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfFbUninvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfFbUninvite.Tag

        public init() {
            self.tag = .sfFbUninvite
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfFbUninvite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfFbUninvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfFbUninvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfFbUninvite = "sf_fb_uninvite"
    }
}
