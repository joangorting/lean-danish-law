import DkLaw.Basic

namespace DkLaw.D.B20020913905
open DkLaw

def law : Law :=
  ⟨"B20020913905", "/eli/retsinfo/2002/9139", "BEKH",
   "Bekendtgørelse om standardreglement for overholdelse af orden i danske lystbådehavne og mindre fiskerihavne", "Standardordensreglementet",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020913905
