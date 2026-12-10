import DkLaw.Basic

namespace DkLaw.D.B19900067205
open DkLaw

def law : Law :=
  ⟨"B19900067205", "/eli/lta/1990/672", "BEKH",
   "Bekendtgørelse om klagevejledning for civilforsvarets værnepligtige", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900067205
