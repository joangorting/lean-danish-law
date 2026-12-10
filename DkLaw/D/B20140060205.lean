import DkLaw.Basic

namespace DkLaw.D.B20140060205
open DkLaw

def law : Law :=
  ⟨"B20140060205", "/eli/lta/2014/602", "BEKH",
   "Bekendtgørelse for Færøerne om gebyr for autorisation m.v. af visse sundhedspersoner", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140060205
