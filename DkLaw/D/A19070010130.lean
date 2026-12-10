import DkLaw.Basic

namespace DkLaw.D.A19070010130
open DkLaw

def law : Law :=
  ⟨"A19070010130", "/eli/lta/1907/101", "LOVH",
   "Lov om et Tilskud af Statskassen til Opførelse af en Bygning for den Hirschsprungske Samling af danske Kunstneres Arbejder og om Samlingens Overgang til Statsejendom", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19070010130
