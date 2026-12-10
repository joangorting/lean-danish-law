import DkLaw.Basic

namespace DkLaw.D.B19910008205
open DkLaw

def law : Law :=
  ⟨"B19910008205", "/eli/lta/1991/82", "BEKH",
   "Bekendtgørelse om ansættelse og afskedigelse af tjenestemænd i lønramme 1-35 i Arbejdsministeriets styrelser", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910008205
