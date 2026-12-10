import DkLaw.Basic

namespace DkLaw.D.B19940080605
open DkLaw

def law : Law :=
  ⟨"B19940080605", "/eli/lta/1994/806", "BEKH",
   "Bekendtgørelse om udvidelse af anvendelsesområdet for lov om adgang til udøvelse af visse erhverv i Danmark for statsborgere i De Europæiske Fællesskaber og de nordiske lande", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940080605
