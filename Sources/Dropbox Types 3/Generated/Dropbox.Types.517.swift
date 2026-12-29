import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberSetProfilePhoto: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberSetProfilePhoto.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberSetProfilePhoto
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberSetProfilePhoto.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberSetProfilePhoto.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberSetProfilePhoto {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSetProfilePhoto = "member_set_profile_photo"
    }
}
