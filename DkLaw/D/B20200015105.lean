import DkLaw.Basic

namespace DkLaw.D.B20200015105
open DkLaw

def law : Law :=
  ⟨"B20200015105", "/eli/lta/2020/151", "BEKH",
   "Bekendtgørelse om infrastruktur for geografisk information i Den Europæiske Union", "INSPIRE-bekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200015105
