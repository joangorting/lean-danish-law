import DkLaw.Basic

namespace DkLaw.D.A20040084329
open DkLaw

def law : Law :=
  ⟨"A20040084329", "/eli/lta/2004/843", "LBKH",
   "Bekendtgørelse for Færøerne af lov om strafforfølgning ved det internationale tribunal til pådømmelse af krigsforbrydelser i det tidligere Jugoslavien", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20040084329
