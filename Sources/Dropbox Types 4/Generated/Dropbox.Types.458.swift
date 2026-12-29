import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubSharedLinkTargetTypeProject: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubSharedLinkTargetTypeProject.Tag

        public init() {
            self.tag = .project
        }

        private init(tag: Dropbox.TeamLogMediaHubSharedLinkTargetTypeProject.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubSharedLinkTargetTypeProject.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubSharedLinkTargetTypeProject {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}
