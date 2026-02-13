class SecretsController < ApplicationController
  MESSAGES = [
    {
      code: "A12345",
      message: <<~MSG
เสียงฝีเท้าดังสะท้อนในทางเดินแคบ ๆ

Cloud: “มีสัญญาณผิดปกติ…”

🚨 ระบบแจ้งเตือนขึ้นสีแดง
สถานะผู้เล่น: ข้อเท้าพลิก
HP ลดลงอย่างช้า ๆ

Tifa: “อย่าฝืน เดี๋ยวแย่กว่าเดิมนะ”

ภารกิจ:
จงค้นหา
🧴 น้ำมันฟื้นฟู
🩹 ผ้าพันแรงดัน

จากคลังเวชภัณฑ์ของ Sector ก่อนที่สถานะจะวิกฤต
      MSG
    },
    {
      code: "B67890",
      message: <<~MSG
🎉 Happy Birthday Tino! This is the next secret message. The adventure continues...
      MSG
    }
  ]

  def index
    session[:current_step] ||= 0
    @step = session[:current_step]
    if @step >= MESSAGES.size
      @end = true
      @end_message = "Congratulations! You've unlocked all secrets. Happy Birthday Tino! 🎉"
      return
    end
    @current_message = MESSAGES[@step][:message]
    @expected_code = MESSAGES[@step][:code]
    @show_message = session[:show_message] || false
    @error = flash[:error]
  end

  def create
    session[:current_step] ||= 0
    step = session[:current_step]
    if step >= MESSAGES.size
      redirect_to root_path, alert: "The adventure is over!"
      return
    end
    entered_code = params[:code]&.strip
    expected_code = MESSAGES[step][:code]
    if entered_code == expected_code
      session[:show_message] = true
      flash[:notice] = "Access granted!"
    else
      session[:show_message] = false
      flash[:error] = "Invalid code. Access denied. Try again."
    end
    Rails.logger.info "Entered: '#{entered_code}' Expected: '#{expected_code}' Match: #{entered_code == expected_code}"
    redirect_to root_path
  end

  def advance
    session[:current_step] ||= 0
    session[:current_step] += 1
    session[:show_message] = false
    redirect_to root_path
  end
end
