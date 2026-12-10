import DkLaw.Basic

namespace DkLaw.D.A19780024730
open DkLaw

def law : Law :=
  ⟨"A19780024730", "/eli/lta/1978/247", "LOVH",
   "Lov om kapitalindskud i Det Danske Stålvalseværk A/S", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19780024730
