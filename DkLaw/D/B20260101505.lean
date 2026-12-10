import DkLaw.Basic

namespace DkLaw.D.B20260101505
open DkLaw

def law : Law :=
  ⟨"B20260101505", "/eli/lta/2026/1015", "BEKH",
   "Bekendtgørelse om regulering af værdigrænse i lov om sikring af kulturværdier i Danmark og om supplerende bestemmelser til forordning om indførsel og import af kulturgenstande", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260101505
