import DkLaw.Basic

namespace DkLaw.D.B20110038205
open DkLaw

def law : Law :=
  ⟨"B20110038205", "/eli/lta/2011/382", "BEKH",
   "Bekendtgørelse om delegation af ministeren for videnskab, teknologi og udviklings beføjelser i lov om elektroniske kommunikationsnet og -tjenester", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110038205
