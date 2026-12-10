import DkLaw.Basic

namespace DkLaw.D.B20220120005
open DkLaw

def law : Law :=
  ⟨"B20220120005", "/eli/lta/2022/1200", "BEKH",
   "Bekendtgørelse om delegation af social- og ældreministerens beføjelser efter akt nr. 333 af 25. august 2022 om udlodningsmidler til drift af ældreorganisationer", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220120005
