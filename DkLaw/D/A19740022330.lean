import DkLaw.Basic

namespace DkLaw.D.A19740022330
open DkLaw

def law : Law :=
  ⟨"A19740022330", "/eli/lta/1974/223", "LOVH",
   "Lov om anvendelse af sommertid", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19740022330
