import DkLaw.Basic

namespace DkLaw.D.B19890060105
open DkLaw

def law : Law :=
  ⟨"B19890060105", "/eli/lta/1989/601", "BEKH",
   "Bekendtgørelse om frikommuneregulativ nr. 4 for Hasle Kommune om overførsel af kompetence i sager vedrørende alkoholbevilling", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890060105
