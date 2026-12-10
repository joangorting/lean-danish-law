import DkLaw.Basic

namespace DkLaw.D.B20130055605
open DkLaw

def law : Law :=
  ⟨"B20130055605", "/eli/lta/2013/556", "BEKH",
   "Bekendtgørelse om forretningsorden for Udvalget for Forsøgsdyr og Alternativer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130055605
