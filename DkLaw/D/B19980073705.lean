import DkLaw.Basic

namespace DkLaw.D.B19980073705
open DkLaw

def law : Law :=
  ⟨"B19980073705", "/eli/lta/1998/737", "BEKH",
   "Bekendtgørelse om ophævelse af forskellige bekendtgørelser om ud- og indførsel af visse dyr og produkter.", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980073705
