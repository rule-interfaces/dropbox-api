import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSfFbUninvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSfFbUninvite.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sfFbUninvite
        }

        private init(tag: Dropbox.TeamLogEventTypeSfFbUninvite.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSfFbUninvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSfFbUninvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfFbUninvite = "sf_fb_uninvite"
    }
}
