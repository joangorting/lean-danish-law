import DkLaw.Basic

namespace DkLaw.D.B20250123005
open DkLaw

def law : Law :=
  ⟨"B20250123005", "/eli/lta/2025/1230", "BEKH",
   "Bekendtgørelse om delegation af social- og boligministerens beføjelser vedr. styrkelse af kommunal social- og sundhedsfaglig behandling til børn og unge med misbrug af opioider og andre rusmidler m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250123005
