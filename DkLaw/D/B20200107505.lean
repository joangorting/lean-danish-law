import DkLaw.Basic

namespace DkLaw.D.B20200107505
open DkLaw

def law : Law :=
  ⟨"B20200107505", "/eli/lta/2020/1075", "BEKH",
   "Bekendtgørelse om efterregulering af det kommunale beskæftigelsestilskud for 2019, midtvejsregulering af det kommunale beskæftigelsestilskud samt opgørelsen af den særlige tilskudsordning for 2020", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200107505
