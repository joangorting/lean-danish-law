import DkLaw.Basic

namespace DkLaw.D.B20140035105
open DkLaw

def law : Law :=
  ⟨"B20140035105", "/eli/lta/2014/351", "BEKH",
   "Bekendtgørelse om frist for klage over omvurdering pr. 1. oktober 2013 af erhvervsejendomme m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140035105
