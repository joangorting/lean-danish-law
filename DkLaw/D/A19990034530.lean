import DkLaw.Basic

namespace DkLaw.D.A19990034530
open DkLaw

def law : Law :=
  ⟨"A19990034530", "/eli/lta/1999/345", "LOVH",
   "Lov om overdragelse af naturgasdistributions- og forsyningsvirksomhed til Dansk Naturgas A/S", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19990034530
