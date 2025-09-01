import Foundation
import SwiftUI

struct LightUpEntryScreen: View {
    @StateObject private var loader: LightUpWebLoader

    init(loader: LightUpWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            LightUpWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                LightUpProgressIndicator(value: percent)
            case .failure(let err):
                LightUpErrorIndicator(err: err)
            case .noConnection:
                LightUpOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct LightUpProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            LightUpLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct LightUpErrorIndicator: View {
    let err: String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct LightUpOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
