import DkLaw.Basic

namespace DkLaw.D.B20250026605
open DkLaw

def law : Law :=
  ⟨"B20250026605", "/eli/lta/2025/266", "BEKH",
   "Bekendtgørelse om henlæggelse af visse beføjelser efter lov om erhvervsfremme til Erhvervsstyrelsen og afskæring af administrativ rekurs af afgørelser truffet af Erhvervsstyrelsen, Danmarks Erhvervsfr", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250026605
