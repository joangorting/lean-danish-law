import DkLaw.Basic

namespace DkLaw.D.B20210178705
open DkLaw

def law : Law :=
  ⟨"B20210178705", "/eli/lta/2021/1787", "BEKH",
   "Bekendtgørelse om regulering af beløb i partiregnskabsloven og partistøtteloven i 2022", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210178705
