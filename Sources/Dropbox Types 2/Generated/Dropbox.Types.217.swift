import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgCaptureTeamSpacePolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgCaptureTeamSpacePolicyChanged.Tag

        public init() {
            self.tag = .captureTeamSpacePolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgCaptureTeamSpacePolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgCaptureTeamSpacePolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgCaptureTeamSpacePolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case captureTeamSpacePolicyChanged = "capture_team_space_policy_changed"
    }
}
