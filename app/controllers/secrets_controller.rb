class SecretsController < ApplicationController
MESSAGES = [
  {
    code: "BD-140293",
    message: <<~MSG
🌟 FINAL FANTASY : HOME FANTASIA 🌟
to UNLOCK special BD GIFTS

การผจญภัยแห่งอาณาจักรบ้านแสนอบอุ่น
🎮 ด่านที่ 1 : โหมดเอาตัวรอดในบ้าน
“Sector Sweet Home”

เสียงแจ้งเตือนดังขึ้นเบา ๆ …

🚨 Emergency Quest! — ข้อเท้าพลิก!
สถานะ: Slow Down

ผู้กล้าต้องรีบออกสำรวจแผนที่บ้าน
เพื่อค้นหาไอเทมฟื้นพลัง:
🧴 ยานวดแห่งการเยียวยา
🩹 ผ้าพันแผลศักดิ์สิทธิ์

เมื่อพบของทั้ง 2 ท่านจะได้รับ code บัฟ
✨ “Healing Breeze” — ฟื้นฟูพลังทันที
    MSG
  },
  {
    code: "BD-90357",
    message: <<~MSG
🧼 Clean Crystal Mission!
เม็ดน้ำยาล้างจานใกล้หมดเกลี้ยง!
พลังงานแห่งความสะอาดกำลังริบหรี่

จงมุ่งหน้าไปยังจุดเติมสต็อก ค้นหารหัสที่ซ่อนอยู่
ก่อนที่คริสตัลความสะอาดจะดับลง!
    MSG
  },

  {
    code: "BD-11628",
    message: <<~MSG
🎁 Hidden Treasure Appears!

หลังอาณาจักร “น้ำยาซักผ้า”
มีแสงระยิบระยับซ่อนอยู่…

เมื่อได้มา
ทางสู่คำใบ้สุดท้ายจะเปิดออก
    MSG
  },

  {
    code: "BD-62047",
    message: <<~MSG
📦 ภารกิจลับสุดท้าย — Plastic Wrap

ค้นหาแผ่นฟิล์มใสแห่งการปกป้อง ห่ออาหาร ป้องกันอันตราย

เมื่อค้นพบ
🎀 จะได้รับ “สายชาร์ตสุดเท่ ตีมสี Evagalion”
เพิ่มค่าความโชคดี + ความเท่ 100%
    MSG
  },
  {
    code: "BD-77430",
    message: <<~MSG
💋 ด่านปลดล็อก

จุ้บ 1 ทีเพื่อรับรหัสลับ ✨
ประตูวาร์ปจะเปิดสู่ด่านถัดไป~
    MSG
  },

  {
    code: "BD-160494",
    message: <<~MSG
🎮 ด่านที่ 2 : โหมดดูแลซูโม่
“Guardian of Warmth”

💊 Migraine Strike!
ปีศาจไมเกรนโจมตีแบบไม่ทันตั้งตัว!

จงเลือก “ยาแก้ปวด” ที่ถูกต้อง
(คำใบ้ซ่อนในกล่องยาโบราณ)

ผ่านภารกิจจะได้รับ
✨ Mind Shield +5 และรหัสลับสู่ด่านถัดไป
    MSG
  },

  {
    code: "BD-39084",
    message: <<~MSG
♨️ Boss Event — ซูโม่ปวดท้องเมนส์!
สถานะบอส: Crimson Moon Debuff

ผู้กล้าต้องค้นหา
🔥 “ถุงน้ำร้อนแห่งแสงอาทิตย์”
เติมพลังความอุ่น แล้วมอบให้ทันเวลา!

สำเร็จแล้วจะได้รับรหัส
💖 บัฟ “Comfort Aura” — เพิ่มค่าความอ่อนโยน
    MSG
  },

  {
    code: "BD-61827",
    message: <<~MSG
🍬 Cough Alert!
เสียงไอสะท้อนทั่วอาณาจักร…

ยาอมถูกเก็บไว้ ณ จุดใด?
ค้นพบแล้วจะได้
🌟 Sweet Voice Buff — เพิ่มความละมุน 1 วันเต็ม

    MSG
  },
  {
    code: "BD-84502",
    message: <<~MSG
🎁 Chapter Reward Chest!

หลังช่วยบอสสำเร็จ
หีบสมบัติสีทองจะปรากฏตรงหน้า

เปิดออกแล้วได้รับ
🎀 ของขวัญสุดเท่ ... แกะได้เลยย
    MSG
  },

  {
    code: "BD-27491",
    message: <<~MSG
💋 ด่านลับขั้นสูง

จุ้บ 2 ที 💕
ปลดล็อคด่านรางวัลระดับพรีเมียม~
    MSG
  },

  {
    code: "BD-140226",
    message: <<~MSG
🎮 ด่านสุดท้าย : เควสต์ลับพิชิตบ้าน
“Reunion of the Cozy Realm”

🗿 คำใบ้แรก — ครกศักดิ์สิทธิ์
เมื่อค้นพบครก
พลังลับของด่านสุดท้ายจะตื่นขึ้น
    MSG
  },

  {
    code: "BD-73168",
    message: <<~MSG
🌶️ Emergency Spice Quest!

ซูโม่ประกาศก้อง:
“ผงลาบหมดแล้ว!”

ผู้กล้าต้องวิ่งไปยังโซนเสบียง
ก่อนรสชาติแห่งจักรวาลจะเสียสมดุล!

สำเร็จแล้วได้รับรหัสและ
🔥 Flavor Mastery +10
    MSG
  },

  {
    code: "BD-40855",
    message: <<~MSG
🪞 Mirror Checkpoint

เมื่อพบกระจก
คำใบ้ใหม่จะปรากฏบนเงาสะท้อน…
แต่เอ๊ะ! กระจกช่างขุ่นมัว

ใกล้จุดเช็คมี
🧴 “น้ำยาสีเขียว” ซ่อนอยู่ไม่ไกล

ค้นพบแล้วจะได้รหัสลับ
✨ Clean Boost Aura
    MSG
  },

  {
    code: "BD-15892",
    message: <<~MSG
🛁 Stock Sanctuary Mode!

หากสบู่ ยาสระผม หรือของใช้หมดเกลี้ยง
ผู้กล้าต้องค้นหา “คลังลับสต็อก”

เมื่อพบแล้วจะได้รับ
🏆 Supply Guardian Title
    MSG
  },

  {
    code: "BD-77777",
    message: <<~MSG
🌟 ภารกิจสำเร็จ! 🌟

แสงออร่านุ่มนวลปกคลุมทั่วอาณาจักรบ้าน
เสียงแฟนแฟร์แห่งชัยชนะดังขึ้น 🎺✨

🎉🎉🎉 HAPPY BIRTHDAY 🎉🎉🎉

ผู้กล้าผ่านทุกด่านเรียบร้อยแล้ว!

💋 จุ้บ 3 ที
เพื่อรับรางวัลสูงสุดในโลกกกกกก 🏆💖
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
