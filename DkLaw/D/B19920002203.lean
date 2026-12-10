import DkLaw.Basic

namespace DkLaw.D.B19920002203
open DkLaw

def law : Law :=
  ⟨"B19920002203", "/eli/lta/1992/22", "ANDH",
   "Anordning om ophævelse af gyldigheden af lov om forbud mod nye danske investeringer m.v. i Sydafrika", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920002203
