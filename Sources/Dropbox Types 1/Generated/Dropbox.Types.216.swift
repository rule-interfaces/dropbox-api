import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRequestedVisibilityPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRequestedVisibilityPassword.Tag

        public init() {
            self.tag = .password
        }

        private init(tag: Dropbox.SharingRequestedVisibilityPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRequestedVisibilityPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRequestedVisibilityPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case password
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingTeamInfo: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}
