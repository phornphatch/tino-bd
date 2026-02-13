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
    @show_success = session[:show_success] || false
    if @show_success
      @success_message = session[:success_message]
    end
    @error = flash[:error]
  end

  def create
    entered_code = params[:code]&.strip
    matching_message = MESSAGES.find { |m| m[:code] == entered_code }
    if matching_message
      session[:show_success] = true
      session[:success_message] = matching_message[:message]
      flash[:notice] = "Access granted!"
    else
      flash[:error] = "Invalid code. Access denied. Try again."
    end
    Rails.logger.info "Entered: '#{entered_code}' Match: #{!matching_message.nil?}"
    redirect_to root_path
  end

  def next
    session[:show_success] = false
    session.delete(:success_message)
    redirect_to root_path
  end
end
