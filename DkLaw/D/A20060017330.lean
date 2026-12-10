import DkLaw.Basic

namespace DkLaw.D.A20060017330
open DkLaw

def law : Law :=
  ⟨"A20060017330", "/eli/lta/2006/173", "LOVH",
   "Lov om ophævelse af lov, hvorved Regjeringen bemyndiges til at meddele »den danske Landmandsbank, Hypothek- og Vexelbank i Kjøbenhavn« forskjellige Begunstigelser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20060017330
