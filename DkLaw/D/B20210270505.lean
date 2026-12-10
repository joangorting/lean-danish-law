import DkLaw.Basic

namespace DkLaw.D.B20210270505
open DkLaw

def law : Law :=
  ⟨"B20210270505", "/eli/lta/2021/2705", "BEKH",
   "Bekendtgørelse for Grønland om lån m.v. til udenlandske moderselskaber", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210270505
