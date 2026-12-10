import DkLaw.Basic

namespace DkLaw.D.B20150010605
open DkLaw

def law : Law :=
  ⟨"B20150010605", "/eli/lta/2015/106", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om anerkendelse af erhvervsmæssige kvalifikationer indenfor fødevarehygiejne", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150010605
