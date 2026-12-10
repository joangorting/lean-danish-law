import DkLaw.Basic

namespace DkLaw.D.B20260121105
open DkLaw

def law : Law :=
  ⟨"B20260121105", "/eli/lta/2026/1211", "BEKH",
   "Bekendtgørelse om Trafikstyrelsens og Jernbanenævnets gebyrer og afgifter på jernbaneområdet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8", "2", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260121105
