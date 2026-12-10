import DkLaw.Basic

namespace DkLaw.D.B19900089605
open DkLaw

def law : Law :=
  ⟨"B19900089605", "/eli/lta/1990/896", "BEKH",
   "Bekendtgørelse om ændring af morarentesatsen i lov om renter ved forsinket betaling, forsikringsaftaleloven m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900089605
