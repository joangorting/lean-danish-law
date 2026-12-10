import DkLaw.Basic

namespace DkLaw.D.B20140075405
open DkLaw

def law : Law :=
  ⟨"B20140075405", "/eli/lta/2014/754", "BEKH",
   "Bekendtgørelse om kommunalt tilskud til biografvirksomhed", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140075405
