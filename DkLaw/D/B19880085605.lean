import DkLaw.Basic

namespace DkLaw.D.B19880085605
open DkLaw

def law : Law :=
  ⟨"B19880085605", "/eli/lta/1988/856", "BEKH",
   "Bekendtgørelse om frikommuneregulativ nr. 13 for Aabenraa om kommunal lejegaranti for lokaler i iværksætterhus på Egelund, Aabenraa (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880085605
