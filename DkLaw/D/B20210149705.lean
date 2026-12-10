import DkLaw.Basic

namespace DkLaw.D.B20210149705
open DkLaw

def law : Law :=
  ⟨"B20210149705", "/eli/lta/2021/1497", "BEKH",
   "Bekendtgørelse om efterregulering af det kommunale beskæftigelsestilskud for 2020 og opgørelsen af den særlige tilskudsordning for 2021", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210149705
