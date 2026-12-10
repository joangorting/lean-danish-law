import DkLaw.Basic

namespace DkLaw.D.B20180062005
open DkLaw

def law : Law :=
  ⟨"B20180062005", "/eli/lta/2018/620", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse for Grønland om nedsættelse af grundkapitalen i erhvervsdrivende fonde og bekendtgørelse for Grønland om opløsning af erhvervsdrivende fonde (likvidation,", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180062005
