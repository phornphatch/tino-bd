import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["video"];

  giveUp() {
    if (confirm("Are you sure? This next thing is.. not pretty.")) {
      this.videoTarget.play();
      this.videoTarget.style.display = "block";
    }
  }
}
