import DkLaw.Basic

namespace DkLaw.D.B20170157605
open DkLaw

def law : Law :=
  ⟨"B20170157605", "/eli/lta/2017/1576", "BEKH",
   "Bekendtgørelse om støtte fra udlodningsmidlerne til hestevæddeløbssporten", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170157605
