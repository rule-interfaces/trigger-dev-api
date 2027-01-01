import Testing
import Trigger_Dev

@Suite struct `Trigger Dev.Key Tests` {}

extension `Trigger Dev.Key Tests` {
    @Test
    func `a description that is not a literal makes the same value`() {
        let text: Swift.String = "tr_dev_sk_test"

        #expect(TriggerDev.Key(text).rawValue == text)
    }
}
