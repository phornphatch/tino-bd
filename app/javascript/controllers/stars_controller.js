import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  connect() {
    this.createStars();
  }

  createStars() {
    const numberOfStars = 150;
    const starSizes = [5.5, 7, 11.5]; // px
    const opacities = [0.6, 0.8, 1];

    for (let i = 0; i < numberOfStars; i++) {
      const star = document.createElement("div");
      star.className = "star";

      // Random horizontal position, start from bottom (CSS handles bottom:-10px)
      star.style.left = Math.random() * 100 + "%";

      // Random size
      const size = starSizes[Math.floor(Math.random() * starSizes.length)];
      star.style.width = size + "px";
      star.style.height = size + "px";

      // Random base opacity
      const baseOpacity =
        opacities[Math.floor(Math.random() * opacities.length)];
      star.style.setProperty("--base-opacity", baseOpacity);

      // Set size var for CSS
      star.style.setProperty("--size", size + "px");

      // Random animation duration for different rising speeds (faster for closer stars)
      const duration = Math.random() * 30 + 15; // 15-45 seconds

      // Random delay to stagger starts
      const delay = (Math.random() * duration) / 2;

      // Random horizontal drift for unique paths
      const driftX = (Math.random() - 0.5) * 100; // -50 to 50 px drift
      star.style.setProperty("--drift-x", driftX + "px");

      star.style.animationDuration = duration + "s";
      star.style.animationDelay = "-" + delay + "s"; // Negative delay for immediate varied starts

      star.style.animationTimingFunction = "linear";

      document.body.appendChild(star);
    }
  }
}
