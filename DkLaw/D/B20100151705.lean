import DkLaw.Basic

namespace DkLaw.D.B20100151705
open DkLaw

def law : Law :=
  ⟨"B20100151705", "/eli/lta/2010/1517", "BEKH",
   "Bekendtgørelse om undtagelser fra anmeldelsespligten til Registret for Udenlandske Tjenesteydere (RUT) (Kortvarige udstationeringer)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100151705
