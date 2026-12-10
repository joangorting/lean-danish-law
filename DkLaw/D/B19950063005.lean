import DkLaw.Basic

namespace DkLaw.D.B19950063005
open DkLaw

def law : Law :=
  ⟨"B19950063005", "/eli/lta/1995/630", "BEKH",
   "Bekendtgørelse om straf for overtrædelse af Det Europæiske Fællesskabs forordninger om EF-sortsbeskyttelse (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950063005
