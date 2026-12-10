import DkLaw.Basic

namespace DkLaw.D.B20100124005
open DkLaw

def law : Law :=
  ⟨"B20100124005", "/eli/lta/2010/1240", "BEKH",
   "Bekendtgørelse om høring af erhvervsorganisationer om sammensætning af Danmarks Eksportråds bestyrelse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100124005
