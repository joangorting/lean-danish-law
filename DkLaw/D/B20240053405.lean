import DkLaw.Basic

namespace DkLaw.D.B20240053405
open DkLaw

def law : Law :=
  ⟨"B20240053405", "/eli/lta/2024/534", "BEKH",
   "Bekendtgørelse om lån m.v. til udenlandske moderselskaber", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240053405
