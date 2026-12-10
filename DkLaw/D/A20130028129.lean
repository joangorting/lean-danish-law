import DkLaw.Basic

namespace DkLaw.D.A20130028129
open DkLaw

def law : Law :=
  ⟨"A20130028129", "/eli/lta/2013/281", "LBKH",
   "Bekendtgørelse af lov om krigs-ulykkesforsikringsrente til enker efter visse fiskere", "Krigsulykkesforsikringsloven",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20130028129
