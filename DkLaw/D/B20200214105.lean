import DkLaw.Basic

namespace DkLaw.D.B20200214105
open DkLaw

def law : Law :=
  ⟨"B20200214105", "/eli/lta/2020/2141", "BEKH",
   "Bekendtgørelse om placering af mindre udlejningskøretøjer på offentlige vejarealer", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200214105
