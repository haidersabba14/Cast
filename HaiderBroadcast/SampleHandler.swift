import ReplayKit

/// ReplayKit entry point. This scaffold validates the broadcast lifecycle;
/// encoded media forwarding to a TV receiver is a separate implementation step.
final class SampleHandler: RPBroadcastSampleHandler {
    override func broadcastStarted(withSetupInfo setupInfo: [String : NSObject]?) {
        NSLog("HAIDER CAST broadcast started")
    }

    override func broadcastPaused() {
        NSLog("HAIDER CAST broadcast paused")
    }

    override func broadcastResumed() {
        NSLog("HAIDER CAST broadcast resumed")
    }

    override func broadcastFinished() {
        NSLog("HAIDER CAST broadcast finished")
    }

    override func processSampleBuffer(_ sampleBuffer: CMSampleBuffer, with sampleBufferType: RPSampleBufferType) {
        // TODO: Encode video/audio and forward via an authenticated WebRTC transport.
        // ReplayKit delivers the sample buffers here after the user consents.
        guard CMSampleBufferIsValid(sampleBuffer) else { return }
    }
}
