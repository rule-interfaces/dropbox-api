import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalSharingControlsActivationStateActive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalSharingControlsActivationStateActive.Tag

        public init() {
            self.tag = .active
        }

        private init(tag: Dropbox.TeamLogExternalSharingControlsActivationStateActive.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalSharingControlsActivationStateActive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalSharingControlsActivationStateActive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case active
    }
}
