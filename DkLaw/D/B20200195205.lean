import DkLaw.Basic

namespace DkLaw.D.B20200195205
open DkLaw

def law : Law :=
  ⟨"B20200195205", "/eli/lta/2020/1952", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om særlige tilskud til specialpædagogisk bistand i ungdomsuddannelser, almene voksenuddannelser og forberedende grunduddannelse m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200195205
