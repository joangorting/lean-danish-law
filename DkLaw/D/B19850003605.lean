import DkLaw.Basic

namespace DkLaw.D.B19850003605
open DkLaw

def law : Law :=
  ⟨"B19850003605", "/eli/lta/1985/36", "BEKH",
   "Bekendtgørelse om ændring af vedtægter m.m. for indkøbsforeningerne for mindre jordbrugere", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19850003605
