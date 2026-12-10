import DkLaw.Basic

namespace DkLaw.D.B20210080305
open DkLaw

def law : Law :=
  ⟨"B20210080305", "/eli/lta/2021/803", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser efter lov om foranstaltninger mod smitsomme og andre overførbare sygdomme", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210080305
