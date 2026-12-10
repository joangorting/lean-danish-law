import DkLaw.Basic

namespace DkLaw.D.A20210219030
open DkLaw

def law : Law :=
  ⟨"A20210219030", "/eli/lta/2021/2190", "LOVH",
   "Lov om gennemførelse af protokol om ændring af dobbeltbeskatningsoverenskomsten mellem Kongeriget Danmark og Ukraine", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20210219030
