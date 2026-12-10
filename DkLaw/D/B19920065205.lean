import DkLaw.Basic

namespace DkLaw.D.B19920065205
open DkLaw

def law : Law :=
  ⟨"B19920065205", "/eli/lta/1992/652", "BEKH",
   "Bekendtgørelse om forvaltningslovens anvendelse på Patientforsikringsforeningens virksomhed", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920065205
