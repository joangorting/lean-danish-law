import DkLaw.Basic

namespace DkLaw.D.B20190057605
open DkLaw

def law : Law :=
  ⟨"B20190057605", "/eli/lta/2019/576", "BEKH",
   "Bekendtgørelse for Færøerne om dødsattester", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190057605
