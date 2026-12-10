import DkLaw.Basic

namespace DkLaw.D.A20140093729
open DkLaw

def law : Law :=
  ⟨"A20140093729", "/eli/lta/2014/937", "LBKH",
   "Bekendtgørelse af lov om etablering af et udvalg om forsvarets og politiets efterretningstjenester", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 7, []⟩ (.node .leaf "2 a" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20140093729
