import DkLaw.Basic

namespace DkLaw.D.A19950109830
open DkLaw

def law : Law :=
  ⟨"A19950109830", "/eli/lta/1995/1098", "LOVH",
   "Lov om indgåelse af dobbeltbeskatningsaftale mellem Den Socialistiske Republik Vietnams regering og Kongeriget Danmarks regering", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19950109830
