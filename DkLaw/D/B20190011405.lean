import DkLaw.Basic

namespace DkLaw.D.B20190011405
open DkLaw

def law : Law :=
  ⟨"B20190011405", "/eli/lta/2019/114", "BEKH",
   "Bekendtgørelse for Færøerne om godkendelse af vedtægt om advokaters pligter med hensyn til behandlingen af betroede midler", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190011405
