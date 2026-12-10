import DkLaw.Basic

namespace DkLaw.D.B20140120105
open DkLaw

def law : Law :=
  ⟨"B20140120105", "/eli/lta/2014/1201", "BEKH",
   "Bekendtgørelse om størrelsen af jordrente og rente af statslån med konjunkturbestemt rente i husmandsbrug", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140120105
