import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["video", "modal"];

  giveUp() {
    if (confirm("Are you sure? This next thing is.. not pretty.")) {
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
