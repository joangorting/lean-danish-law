import DkLaw.Basic

namespace DkLaw.D.B20110084105
open DkLaw

def law : Law :=
  ⟨"B20110084105", "/eli/lta/2011/841", "BEKH",
   "Bekendtgørelse om undladelse af at give klagevejledning i forbindelse med vedtagelse af bødeforelæg", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110084105
