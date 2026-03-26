import Foundation

// NOTE: In a real Xcode project this would import:
// import AVFoundation

/// Manages the camera capture session for exercise detection.
///
/// ## How it works (Phase 2):
///
/// 1. Set up `AVCaptureSession` with front camera (`AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .front)`).
/// 2. Add `AVCaptureVideoDataOutput` with a delegate that receives `CMSampleBuffer` frames.
/// 3. Convert each frame to `CVPixelBuffer` and pass to `PoseDetecting`.
/// 4. Provide a `PreviewLayer` (or `AVCaptureVideoPreviewLayer`) for the SwiftUI camera view.
/// 5. Handle camera permissions via `AVCaptureDevice.requestAccess(for: .video)`.
///
/// Privacy: No frames are stored or transmitted. All processing is on-device and real-time.
///
final class CameraManager: ObservableObject {
    @Published var isRunning: Bool = false
    @Published var permissionGranted: Bool = false

    /// Frame callback — called on every video frame for pose processing.
    var onFrame: ((Any) -> Void)?

    func requestPermission() async -> Bool {
        // Phase 2: AVCaptureDevice.requestAccess(for: .video)
        return false
    }

    func startSession() {
        // Phase 2: Configure and start AVCaptureSession
    }

    func stopSession() {
        // Phase 2: Stop AVCaptureSession
    }
}
