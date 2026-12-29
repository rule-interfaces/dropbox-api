public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DropboxContracts2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            var template: DropboxContracts2.Team.Properties.Template { get }
        }
    }
}

extension DropboxContracts2.Team.Properties: HTTP.Interface {}
