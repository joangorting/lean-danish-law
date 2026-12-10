import DkLaw.Basic

namespace DkLaw.D.B20140069105
open DkLaw

def law : Law :=
  ⟨"B20140069105", "/eli/lta/2014/691", "BEKH",
   "Bekendtgørelse om procedureregler ved en elevs fritagelse for kristendomskundskab i folkeskolen", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140069105
