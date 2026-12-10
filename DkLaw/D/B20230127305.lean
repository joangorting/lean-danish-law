import DkLaw.Basic

namespace DkLaw.D.B20230127305
open DkLaw

def law : Law :=
  ⟨"B20230127305", "/eli/lta/2023/1273", "BEKH",
   "Bekendtgørelse for Grønland om ophævelse af lov om udstedelse af NemID med offentlig digital signatur til fysiske personer og til medarbejdere i juridiske enheder, som sat i kraft ved kongelig anordni", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230127305
