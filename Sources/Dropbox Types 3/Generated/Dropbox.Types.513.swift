import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberDeleteProfilePhoto: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberDeleteProfilePhoto.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberDeleteProfilePhoto
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberDeleteProfilePhoto.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberDeleteProfilePhoto.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberDeleteProfilePhoto {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberDeleteProfilePhoto = "member_delete_profile_photo"
    }
}
