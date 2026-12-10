import DkLaw.Basic

namespace DkLaw.D.B20000069605
open DkLaw

def law : Law :=
  ⟨"B20000069605", "/eli/lta/2000/696", "BEKH",
   "Bekendtgørelse om afholdelse af eftersyn af likvide beholdninger, varebeholdninger og andre aktiver ved statslige institutioner m.fl.", "Kasseeftersynsbekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000069605
