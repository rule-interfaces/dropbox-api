import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalSharingControlsActivationStateDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalSharingControlsActivationStateDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogExternalSharingControlsActivationStateDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalSharingControlsActivationStateDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalSharingControlsActivationStateDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
