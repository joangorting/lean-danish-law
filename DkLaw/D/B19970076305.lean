import DkLaw.Basic

namespace DkLaw.D.B19970076305
open DkLaw

def law : Law :=
  ⟨"B19970076305", "/eli/lta/1997/763", "BEKH",
   "Bekendtgørelse om dækning af omkostninger ved den i ophavsretslovens § 52 nævnte forligsmands virksomhed", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970076305
