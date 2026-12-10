import DkLaw.Basic

namespace DkLaw.D.B20140080705
open DkLaw

def law : Law :=
  ⟨"B20140080705", "/eli/lta/2014/807", "BEKH",
   "Bekendtgørelse om indberetning af timer til indkomstregistret for udbetalte sygedagpenge efter lov om sygedagpenge, barselsdagpenge efter barselloven samt arbejdsløshedsdagpenge og midlertidig arbejds", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140080705
