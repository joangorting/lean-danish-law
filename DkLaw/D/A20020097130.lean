import DkLaw.Basic

namespace DkLaw.D.A20020097130
open DkLaw

def law : Law :=
  ⟨"A20020097130", "/eli/lta/2002/971", "LOVH",
   "Lov om dansk tiltrædelse af artikel 10 (undgåelse af dobbeltbeskatning) i luftfartsoverenskomst af 14. marts 2000 mellem Danmark og Hongkong.", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20020097130
