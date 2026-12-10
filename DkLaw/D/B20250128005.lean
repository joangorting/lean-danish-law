import DkLaw.Basic

namespace DkLaw.D.B20250128005
open DkLaw

def law : Law :=
  ⟨"B20250128005", "/eli/lta/2025/1280", "BEKH",
   "Bekendtgørelse om iværksættelse af ændringer for egen regning og risiko før godkendelse i forbindelse med visse vådområde- og lavbundprojekter m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250128005
