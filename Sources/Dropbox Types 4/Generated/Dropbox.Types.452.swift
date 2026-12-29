import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubProjectRoleEditor: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubProjectRoleEditor.Tag

        public init() {
            self.tag = .editor
        }

        private init(tag: Dropbox.TeamLogMediaHubProjectRoleEditor.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubProjectRoleEditor.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubProjectRoleEditor {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case editor
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubProjectRoleOwner: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubProjectRoleOwner.Tag

        public init() {
            self.tag = .owner
        }

        private init(tag: Dropbox.TeamLogMediaHubProjectRoleOwner.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubProjectRoleOwner.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubProjectRoleOwner {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case owner
    }
}
