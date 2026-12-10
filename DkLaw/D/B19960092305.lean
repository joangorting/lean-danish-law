import DkLaw.Basic

namespace DkLaw.D.B19960092305
open DkLaw

def law : Law :=
  ⟨"B19960092305", "/eli/lta/1996/923", "BEKH",
   "Bekendtgørelse om ansættelse og afskedigelse af tjenestemænd i lønramme 1-35 i institutioner under Socialministeriet", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960092305
