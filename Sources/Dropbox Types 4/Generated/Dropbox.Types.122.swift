import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSfFbInvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSfFbInvite.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sfFbInvite
        }

        private init(tag: Dropbox.TeamLogEventTypeSfFbInvite.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSfFbInvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSfFbInvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfFbInvite = "sf_fb_invite"
    }
}
