import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["video", "modal"];

  giveUp() {
    if (confirm("TINO, the BD boy.. really? I’m disappointed you’re giving up. Behold this… and accept your fate?!!!")) {
      this.modalTarget.style.display = "block";
      this.videoTarget.play();
    }
  }

  closeModal() {
    this.modalTarget.style.display = "none";
    this.videoTarget.pause();
    this.videoTarget.currentTime = 0;
  }
}
