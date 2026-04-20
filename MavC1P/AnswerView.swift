import SwiftUI

struct AnswerView: View {
    
    @Binding var isAnswer: Bool
    
    var body: some View {
        VStack(spacing:0) {
            
            Image("배")
                .resizable()
                .scaledToFill()
                .frame(width: 430, height: 350)
            
            VStack{
                Image("미모지")
                    .resizable()
                    .frame(width: 50, height: 50)
                    .padding(.trailing, 260)
                    .offset(y: 10)
                
                Text("Q. 매버릭이 가장 좋아하는 영화는 ?!")
                    .font(.system(size:22,weight:.bold))
            }.offset(y: 65)
                .font(Font.headline.italic())
            
            
            Button("Answer!"){
                withAnimation(.spring()){isAnswer = true}
            }
            .buttonStyle(.borderedProminent)
            .buttonSizing(.flexible)
            .font(.headline)
            .padding(.horizontal,80)
            .offset(y: 250)
            Spacer()
        }
        .padding()
        .ignoresSafeArea(edges: .all)
    }
}

