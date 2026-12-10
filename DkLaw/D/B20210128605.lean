import DkLaw.Basic

namespace DkLaw.D.B20210128605
open DkLaw

def law : Law :=
  ⟨"B20210128605", "/eli/lta/2021/1286", "BEKH",
   "Bekendtgørelse om godkendte private leverandørers indberetningspligt af ventetider ved høreapparatbehandling", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210128605
