import DkLaw.Basic

namespace DkLaw.D.A19960121530
open DkLaw

def law : Law :=
  ⟨"A19960121530", "/eli/lta/1996/1215", "LOVH",
   "Lov om indgåelse af aftale mellem Kongeriget Danmarks regering og Kongeriget Sveriges regering om ophævelse af grænsegængerreglen", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19960121530
