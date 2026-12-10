import DkLaw.Basic

namespace DkLaw.D.B20170125405
open DkLaw

def law : Law :=
  ⟨"B20170125405", "/eli/lta/2017/1254", "BEKH",
   "Bekendtgørelse om regulering af beløb i henhold til arveloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170125405
