import DkLaw.Basic

namespace DkLaw.D.B20150097605
open DkLaw

def law : Law :=
  ⟨"B20150097605", "/eli/lta/2015/976", "BEKH",
   "Bekendtgørelse om ikrafttræden af den reviderede konvention mellem Danmark, Finland, Island, Norge og Sverige om arv og dødsboskifte", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150097605
