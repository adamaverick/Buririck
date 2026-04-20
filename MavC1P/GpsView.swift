import SwiftUI

struct GpsView: View {
    @State var isMainView: Bool = false
    
    var body: some View {
        ZStack {
            Image("바다배경")
            VStack {
                
                Image("해적선2")
                    .resizable()
                    .frame(width: 160, height: 130)
                    .offset(x: -100, y: 450)
                Image("해적선2")
                    .resizable()
                    .frame(width: 160, height: 130)
                    .offset(x: 100, y: 370)
                Image("해적선2") // 사용자 배
                    .resizable()
                    .frame(width: 200, height: 180)
                    .offset(x:0, y:-100)
                
                Button(action: {
                    isMainView = true
                }) {
                    Image("해적선2")
                        .resizable()
                        .frame(width: 160, height: 130)
                    
                }
                .offset(x: 50, y: -550)
              
            }
        }
        .fullScreenCover(isPresented: $isMainView) {
            QuizView(isMainView: $isMainView)
        }
    }
}


#Preview {
    GpsView()
}
