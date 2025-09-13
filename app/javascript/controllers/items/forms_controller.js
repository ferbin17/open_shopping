import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["priceUnit"]

  saleTypeChanged(event) {
    if (!this.hasPriceUnitTarget) return

    const { target } = event
    if (target?.value == "weight") {
      this.priceUnitTarget.closest(".mb-4").classList.remove("hidden")
      this.priceUnitTarget.disabled = false
    }
    else {
      this.priceUnitTarget.closest(".mb-4").classList.add("hidden")
      this.priceUnitTarget.disabled = true
    }
  }
}
