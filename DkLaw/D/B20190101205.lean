import DkLaw.Basic

namespace DkLaw.D.B20190101205
open DkLaw

def law : Law :=
  ⟨"B20190101205", "/eli/lta/2019/1012", "BEKH",
   "Bekendtgørelse om sikkerhedsstempelmærker på tobaksvarer", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190101205
