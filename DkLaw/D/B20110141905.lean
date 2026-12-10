import DkLaw.Basic

namespace DkLaw.D.B20110141905
open DkLaw

def law : Law :=
  ⟨"B20110141905", "/eli/lta/2011/1419", "BEKH",
   "Bekendtgørelse om anvendelse af visse regler i udlændingeloven over for Island, Liechtenstein, Norge og Schweiz (Eurodac-forordningen og Dublinforordningen)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110141905
