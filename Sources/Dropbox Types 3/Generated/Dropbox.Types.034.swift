import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberSetProfilePhoto: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberSetProfilePhoto.Tag

        public init() {
            self.tag = .memberSetProfilePhoto
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberSetProfilePhoto.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberSetProfilePhoto.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberSetProfilePhoto {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSetProfilePhoto = "member_set_profile_photo"
    }
}
