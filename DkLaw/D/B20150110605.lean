import DkLaw.Basic

namespace DkLaw.D.B20150110605
open DkLaw

def law : Law :=
  ⟨"B20150110605", "/eli/lta/2015/1106", "BEKH",
   "Bekendtgørelse om samarbejde ved koordinering og planlægning af offentlig servicetrafik m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150110605
