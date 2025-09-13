import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["promoTypeSelect", "conditionalField"]

  connect() {
    this.toggleFields()
  }

  toggleFields() {
    const selectedType = this.promoTypeSelectTarget.value

    this.conditionalFieldTargets.forEach(field => {
      const types = field.dataset.promoTypes.split(",")

      if (types.includes(selectedType)) {
        field.classList.remove("hidden")
      } else {
        field.classList.add("hidden")
      }
    })
  }
}
