import DkLaw.Basic

namespace DkLaw.D.A19410019930
open DkLaw

def law : Law :=
  ⟨"A19410019930", "/eli/lta/1941/199", "LOVH",
   "Lov om Ekspropriation til Formaal vedrørende Rets-, Politi- og Fængselsvæsenet.(* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19410019930
