import DkLaw.Basic

namespace DkLaw.D.A19340003530
open DkLaw

def law : Law :=
  ⟨"A19340003530", "/eli/lta/1934/35", "LOVH",
   "Lov angaaende Konvention mellem Danmark, Finland, Island, Norge og Sverige om Konkurs.(* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19340003530
