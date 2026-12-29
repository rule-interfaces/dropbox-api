import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubSharedLinkTargetTypeBundle: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMediaHubSharedLinkTargetTypeBundle.Tag

        public init() {
            self.tag = .bundle
        }

        private init(tag: Dropbox.TeamLogMediaHubSharedLinkTargetTypeBundle.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMediaHubSharedLinkTargetTypeBundle.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMediaHubSharedLinkTargetTypeBundle {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bundle
    }
}
