
import SwiftUI

struct QuizView: View {
    
    @State var isAnswer: Bool = false
    @State var isEnd: Bool = false
    
    @Binding var isMainView: Bool
    
    var body: some View {
        if isAnswer {
            ZStack{
                AnswerView(isAnswer: $isAnswer)
                Color.white.ignoresSafeArea()
                    .opacity(0.7)
                
                VStack{
                    
                    Spacer()
                    
                    HStack{
                        
                        Button {
                            
                        } label: {
                            Text("Oops !")
                                .font(.system(size: 23))
                                .frame(width: 110, height: 60)
                                .background(Color(.red))
                                .foregroundStyle(Color.white)
                                .cornerRadius(30)
                            
                        }
                        .padding(.horizontal,20)
                        
                        
                        Button {
                            isEnd = true
                            
                        } label: {
                            Text("Bingo !")
                                .font(.system(size: 23))
                                .frame(width: 110, height: 60)
                                .background(Color(.blue))
                                .foregroundStyle(Color.white)
                                .cornerRadius(30)
                            
                        }
                        .padding(.horizontal,20)
                        
                    }
                    
                }
                .padding(.bottom,400)
            }
            .sheet(isPresented: $isEnd) {
                VStack{
                    Image("결과창")
                        .resizable()
                        .frame(width: 400, height: 250)
                        .offset(y: -90)
                    
                    Text("축하해요 !")
                        .font(.system(size:22,weight:.bold))
                    
                        .padding(10)
                    
                    Text("매버릭 Crew에 납치되셨습니다👏🏻")
                        .font(.system(size:22,weight:.bold))
                    
                    Button {
                     isMainView = false
                    } label: {
                        Text("Main")
                            .font(.system(size: 20))
                            .frame(width: 130, height: 40)
                            .background(Color(.blue))
                            .foregroundStyle(Color.white)
                            .cornerRadius(30)
                        
                    }.offset(y: 150)
                    
                    
                }
                
            }
            
            
        } else {
            AnswerView(isAnswer: $isAnswer)
        }
        
    }
}

#Preview {
    QuizView(isMainView: .constant(true))
}


