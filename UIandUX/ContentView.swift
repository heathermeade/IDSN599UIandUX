//
//  ContentView.swift
//  UIandUX
//
//  Created by Heather Meade on 9/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var goToNextPage = false
    @State private var hueOffset: Double = 0.0
    var body: some View {
        NavigationStack {
                ZStack{
                    LinearGradient(gradient: Gradient(colors: [.orange.opacity(0.4), .orange.opacity(0.1), .orange.opacity(0.6)]),
                                   startPoint: .topLeading,
                                   endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                    .onAppear {
                        withAnimation(.linear(duration: 10).repeatForever(autoreverses: false)) {
                            hueOffset = 360
                        }
                    }
                    VStack{
                        Image(systemName: "music.note.house.fill")
                            .foregroundColor(.orange.opacity(0.8))
                            .font(.system(size:80))
                        NavigationLink(destination: signInView()){
                            Text("Log In")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.gray.opacity(0.2))
                                )
                        }
                        .padding(.horizontal, 40.0)
                        .padding(.top, 15.0)
                        NavigationLink(destination: createAccountView()){
                            Text("Create Account")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.gray.opacity(0.2))
                                )
                        }
                        .padding(.horizontal, 40.0)
                        .padding(.top, 15.0)
                    }
                }
        }
    }
}

struct signInView: View {
    @AppStorage("username") private var username: String = ""
    @State private var inputUsername: String = ""
    @State private var password: String = ""
    var body: some View {
        VStack {
            Image(systemName: "music.note.house.fill")
                .foregroundColor(.orange.opacity(0.8))
                .font(.system(size:80))
                //.padding(.top, 100.0)
            TextField("Username", text: $inputUsername)
                .padding()
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.orange, lineWidth: 1)
                    )
                .padding(.horizontal, 40)
                .padding(.top, 15)
                .font(.system(size: 18))
            TextField("Password", text: $password)
                .padding()
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.orange, lineWidth: 1)
                    )
                .padding(.horizontal, 40)
                .padding(.top, 15)
                .font(.system(size: 18))
            NavigationLink(destination: ProfileView()) {
                Text("Continue")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.orange.opacity(0.8))
                    )
            }
            .padding(.horizontal, 40.0)
            .padding(.top, 15.0)
            .simultaneousGesture(TapGesture().onEnded({ username = inputUsername }))
        }
    }
}

struct createAccountView: View {
    @State private var email: String = ""
    @State private var name: String = ""
    @State private var birthMonth: String = ""
    @State private var birthDay: String = ""
    @State private var birthYear: String = ""
    @AppStorage("username") private var username: String = ""
    @State private var inputUsername: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var bio: String = "Write a bio"
    @State private var selectedState: String? = nil
    @State private var showingTerms = false
    @State private var navigateToInterests = false
    let states = ["Alabama", "Alaska", "Arizona", "Arkansas", "California", "Colorado", "Connecticut", "Delaware", "Florida", "Georgia", "Hawaii", "Idaho", "Illinois", "Indiana", "Iowa", "Kansas", "Kentucky", "Louisiana", "Maine", "Maryland", "Massachusetts", "Michigan", "Minnesota", "Mississippi", "Missouri", "Montana", "Nebraska", "Nevada", "New Hampshire", "New Jersey", "New Mexico", "New York", "North Carolina", "North Dakota", "Ohio", "Oklahoma", "Oregon", "Pennsylvania", "Rhode Island", "South Carolina", "South Dakota", "Tennessee", "Texas", "Utah", "Vermont", "Virginia", "Washington", "West Virginia", "Wisconsin", "Wyoming"] //Used ChatGPT to create this list
    var body: some View {
        TabView {
            ZStack {
                VStack {
                    Text("Let's get started!")
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                        .padding()
                        .foregroundStyle(.orange)
                    TextField("Enter your email...", text: $email)
                        .padding()
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.orange, lineWidth: 1)
                            )
                        .padding(.horizontal, 40)
                        .padding(.top, 15)
                        .font(.system(size: 18))
                    Text("Swipe to continue")
                        .font(.body)
                        .foregroundColor(.orange)
                        .padding(.top, 30.0)
                }
            }
            ZStack {
                VStack{
                    Text("What's your name?")
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                        .padding()
                        .foregroundStyle(.orange)
                    TextField("Name...", text: $name)
                        .padding()
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.orange, lineWidth: 1)
                            )
                        .padding(.horizontal, 40)
                        .padding(.top, 15)
                        .font(.system(size: 18))
                    Text("Swipe to continue")
                        .font(.body)
                        .foregroundColor(.orange)
                        .padding(.top, 30.0)
                    }
            }
            ZStack {
                VStack{
                    Text("Where are you from?")
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                        .padding()
                        .foregroundStyle(.orange)
                    Menu {
                        ForEach(states, id: \.self) { state in
                            Button(state) { selectedState = state }
                        }
                    } label: {
                        HStack {
                            Text(selectedState ?? "State")
                                .foregroundColor(.gray)
                            Spacer()
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.white)
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.orange, lineWidth: 1)
                        )
                    }
                    .padding(.horizontal, 40)
                    .padding(.top, 15)
                    Text("Swipe to continue")
                        .font(.body)
                        .foregroundColor(.orange)
                        .padding(.top, 30.0)
                    }
            }
            ZStack {
                VStack{
                    Text("Date of birth")
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                        .padding()
                        .foregroundStyle(.orange)
                    HStack{
                        TextField("Month", text: $birthMonth)
                            .padding()
                            .background(Color.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.orange, lineWidth: 1)
                                )
                            .padding(.top, 15)
                            .padding(.leading, 20)
                            .font(.system(size: 18))
                        TextField("Day", text: $birthDay)
                            .padding()
                            .background(Color.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.orange, lineWidth: 1)
                                )
                            .padding(.top, 15)
                            .font(.system(size: 18))
                        TextField("Year", text: $birthYear)
                            .padding()
                            .background(Color.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.orange, lineWidth: 1)
                                )
                            .padding(.top, 15)
                            .padding(.trailing, 20)
                            .font(.system(size: 18))
                    }
                    Text("Swipe to continue")
                        .font(.body)
                        .foregroundColor(.orange)
                        .padding(.top, 30.0)
                    }
            }
            ZStack{
                VStack{
                    Text("Create your account")
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                        .padding()
                        .foregroundStyle(.orange)
                    TextField("Select a username", text: $inputUsername)
                        .padding()
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.orange, lineWidth: 1)
                            )
                        .padding(.horizontal, 40)
                        .padding(.top, 15)
                        .font(.system(size: 18))
                    TextEditor(text: $bio)
                        .frame(height: 120)
                        .padding()
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.orange, lineWidth: 1)
                            )
                        .padding(.horizontal, 40)
                        .padding(.top, 15)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                    Text("Swipe to continue")
                        .font(.body)
                        .foregroundColor(.orange)
                        .padding(.top, 30.0)
                }
            }
            ZStack{
                VStack{
                    Text("Make it official")
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                        .padding()
                        .foregroundStyle(.orange)
                    TextField("Create password", text: $password)
                        .padding()
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.orange, lineWidth: 1)
                        )
                        .padding(.horizontal, 40)
                        .padding(.top, 15)
                        .font(.system(size: 18))
                    TextField("Confirm password", text: $confirmPassword)
                        .padding()
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.orange, lineWidth: 1)
                        )
                        .padding(.horizontal, 40)
                        .padding(.top, 15)
                        .font(.system(size: 18))
                    Button(action: {
                        showingTerms = true
                        username = inputUsername
                    }) {
                        Text("Continue")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.orange.opacity(0.8))
                            )
                    }
                    .padding(.horizontal, 40.0)
                    .padding(.top, 40.0)
                    .sheet(isPresented: $showingTerms) {
                        termsAndConditions(navigateToInterests: $navigateToInterests)
                    }
                    .navigationDestination(isPresented: $navigateToInterests){
                        interestsView()
                    }
                }
            }
        }.tabViewStyle(.page)
            .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
    }
}

struct termsAndConditions : View {
    @Environment(\.dismiss) var dismiss
    @Binding var navigateToInterests: Bool
    var body: some View {
        VStack{
            Text("Terms and Conditions")
                .font(.largeTitle)
                .fontWeight(.semibold)
                .padding()
                .foregroundStyle(.gray)
            Button(action: {
                dismiss()
                navigateToInterests = true
            }) {
                Text("Accept")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.orange.opacity(0.8))
                    )
            }
            .padding(.horizontal, 40.0)
            .padding(.top, 40.0)
            Button(action: { dismiss() }) {
                Text("Do not accept")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.gray.opacity(0.4))
                    )
            }
            .padding(.horizontal, 40.0)
            .padding(.top, 40.0)
            
        }
    }
}

struct interestsView : View {
    @State private var mountainFilled = false
    @State private var petFilled = false
    @State private var bookFilled = false
    @State private var runFilled = false
    @State private var swimFilled = false
    @State private var bikeFilled = false
    @State private var gamingFilled = false
    @State private var paintFilled = false
    @State private var cameraFilled = false
    var body: some View {
        ZStack {
            VStack {
                Text("Select your interests")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .padding()
                    .foregroundStyle(.orange)
                HStack {
                    Button{ mountainFilled.toggle() }
                    label: {
                        VStack {
                            Image(systemName: "mountain.2")
                                .font(.system(size:60))
                                .symbolVariant(mountainFilled ? .fill : .none )
                                .foregroundColor(.orange.opacity(0.6))
                            Text("Nature")
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                    }
                    Button{ petFilled.toggle() }
                    label: {
                        VStack {
                            Image(systemName: "dog")
                                .font(.system(size:60))
                                .symbolVariant(petFilled ? .fill : .none )
                                .foregroundColor(.orange.opacity(0.6))
                            Text("Pets")
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                    }
                    Button{ bookFilled.toggle() }
                    label: {
                        VStack {
                            Image(systemName: "book")
                                .font(.system(size:60))
                                .symbolVariant(bookFilled ? .fill : .none )
                                .foregroundColor(.orange.opacity(0.6))
                            Text("Reading")
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                    }
                        
                }.padding()
                HStack {
                    Button{ runFilled.toggle() }
                    label: {
                        VStack {
                            Image(systemName: "figure.run.circle")
                                .font(.system(size:80))
                                .symbolVariant(runFilled ? .fill : .none )
                                .foregroundColor(.orange.opacity(0.6))
                            Text("Running")
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                    }
                    Button{ swimFilled.toggle() }
                    label: {
                        VStack {
                            Image(systemName: "figure.pool.swim.circle")
                                .font(.system(size:80))
                                .symbolVariant(swimFilled ? .fill : .none )
                                .foregroundColor(.orange.opacity(0.6))
                            Text("Swimming")
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                    }
                    Button{ bikeFilled.toggle() }
                    label: {
                        VStack {
                            Image(systemName: "figure.outdoor.cycle.circle")
                                .font(.system(size:80))
                                .symbolVariant(bikeFilled ? .fill : .none )
                                .foregroundColor(.orange.opacity(0.6))
                            Text("Cycling")
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                    }
                        
                }
                HStack {
                    Button{ gamingFilled.toggle() }
                    label: {
                        VStack {
                            Image(systemName: "gamecontroller")
                                .font(.system(size:60))
                                .symbolVariant(gamingFilled ? .fill : .none )
                                .foregroundColor(.orange.opacity(0.6))
                            Text("Gaming")
                                .font(.caption)
                                .foregroundColor(.orange)
                                .padding(.top, 5.0)
                        }
                    }
                    Button{ paintFilled.toggle() }
                    label: {
                        VStack {
                            Image(systemName: "paintbrush")
                                .font(.system(size:60))
                                .symbolVariant(paintFilled ? .fill : .none )
                                .foregroundColor(.orange.opacity(0.6))
                            Text("Art")
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                    }
                    Button{ cameraFilled.toggle() }
                    label: {
                        VStack {
                            Image(systemName: "camera")
                                .font(.system(size:60))
                                .symbolVariant(cameraFilled ? .fill : .none )
                                .foregroundColor(.orange.opacity(0.6))
                            Text("Photography")
                                .font(.caption)
                                .foregroundColor(.orange)
                                .padding(.top, 5.0)
                        }
                    }
                        
                }.padding(.vertical)
                NavigationLink(destination: ProfileView()) {
                    Text("Finish profile")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.orange.opacity(0.8))
                        )
                }
                .padding(.horizontal, 40.0)
                .padding(.top, 15.0)
            }
        }
    }
}

struct ProfileView: View {
    @AppStorage("username") private var username: String = ""
    var body: some View {
        VStack{
            Text("Profile")
                .font(.title)
                .fontWeight(.semibold)
                .padding()
                .foregroundStyle(.orange)
            HStack{
                Image(systemName: "person.fill")
                    .foregroundColor(.orange.opacity(0.8))
                    .font(.system(size:60))
                Text("\(username)")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .padding()
                    .foregroundStyle(.orange)
            }
            .padding()
            NavigationStack{
                ScrollView{
                    VStack(alignment: .leading, spacing: 16){
                        Text("Settings")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                            .foregroundStyle(.gray)
                        HStack{
                            Image(systemName: "person.circle")
                                .font(.system(size:30))
                                .foregroundStyle(.gray)
                            Text("Personal information")
                                .font(.body)
                                .foregroundStyle(.gray)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 14)
                        .contentShape(Rectangle())
                        Divider().padding(.leading, 44)
                        HStack{
                            Image(systemName: "shield")
                                .font(.system(size:30))
                                .foregroundStyle(.gray)
                            Text("Login and security")
                                .font(.body)
                                .foregroundStyle(.gray)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 14)
                        .contentShape(Rectangle())
                        Divider().padding(.leading, 44)
                        HStack{
                            Image(systemName: "gear")
                                .font(.system(size:30))
                                .foregroundStyle(.gray)
                            Text("Settings")
                                .font(.body)
                                .foregroundStyle(.gray)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 14)
                        .contentShape(Rectangle())
                        Divider().padding(.leading, 44)
                        HStack{
                            Image(systemName: "bell")
                                .font(.system(size:30))
                                .foregroundStyle(.gray)
                            Text("Notifications")
                                .font(.body)
                                .foregroundStyle(.gray)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 14)
                        .contentShape(Rectangle())
                        Divider().padding(.leading, 44)
                        HStack{
                            Image(systemName: "accessibility")
                                .font(.system(size:30))
                                .foregroundStyle(.gray)
                            Text("Accessibility")
                                .font(.body)
                                .foregroundStyle(.gray)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 14)
                        .contentShape(Rectangle())
                        Divider().padding(.leading, 44)
                    }
                    .padding(.horizontal)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
