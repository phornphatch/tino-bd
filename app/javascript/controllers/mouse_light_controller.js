import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  connect() {
    this.light = document.createElement("div");
    this.light.classList.add("mouse-light");
    document.body.appendChild(this.light);
    document.addEventListener("mousemove", this.updateLight.bind(this));
  }

  updateLight(e) {
    this.light.style.left = e.clientX + "px";
    this.light.style.top = e.clientY + "px";
  }

  disconnect() {
    if (this.light) {
      this.light.remove();
    }
    document.removeEventListener("mousemove", this.updateLight.bind(this));
  }
}
