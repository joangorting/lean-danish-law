import DkLaw.Basic

namespace DkLaw.D.B20210225305
open DkLaw

def law : Law :=
  ⟨"B20210225305", "/eli/lta/2021/2253", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fund af højpatogen aviær influenza ved Boeslunde i Slagelse Kommune", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210225305
