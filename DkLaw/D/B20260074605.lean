import DkLaw.Basic

namespace DkLaw.D.B20260074605
open DkLaw

def law : Law :=
  ⟨"B20260074605", "/eli/lta/2026/746", "BEKH",
   "Bekendtgørelse om Schengenretsakter, som Danmark har tilsluttet sig i medfør af artikel 4 i protokol nr. 22 om Danmarks stilling, der knytter sig til Traktaten om Den Europæiske Union og Traktaten om ", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260074605
