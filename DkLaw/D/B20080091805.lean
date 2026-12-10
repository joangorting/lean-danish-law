import DkLaw.Basic

namespace DkLaw.D.B20080091805
open DkLaw

def law : Law :=
  ⟨"B20080091805", "/eli/lta/2008/918", "BEKH",
   "Bekendtgørelse for Færøerne om hvilke fysiske og juridiske personer der kan udføre tjenesteydelser i forbindelse med værdipapirhandel på erhvervsmæssigt grundlag uden tilladelse efter lov om finansiel", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080091805
