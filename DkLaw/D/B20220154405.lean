import DkLaw.Basic

namespace DkLaw.D.B20220154405
open DkLaw

def law : Law :=
  ⟨"B20220154405", "/eli/lta/2022/1544", "BEKH",
   "Bekendtgørelse om ansøgning om at blive notificeret overensstemmelsesvurderingsorgan og om, at visse opgaver på droneområdet udføres af DANAK - Den Danske Akkrediteringsfond", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220154405
