import DkLaw.Basic

namespace DkLaw.D.B20050122205
open DkLaw

def law : Law :=
  ⟨"B20050122205", "/eli/lta/2005/1222", "BEKH",
   "Bekendtgørelse om håndtering af lægemidler på sygehusafdelinger og andre behandlende institutioner", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050122205
