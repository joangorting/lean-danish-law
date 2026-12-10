import DkLaw.Basic

namespace DkLaw.D.B20070042405
open DkLaw

def law : Law :=
  ⟨"B20070042405", "/eli/lta/2007/424", "BEKH",
   "Bekendtgørelse om visse spørgsmål vedrørende gennemførelse af parallelaftale om Bruxelles I-forordningen", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070042405
