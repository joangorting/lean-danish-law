import DkLaw.Basic

namespace DkLaw.D.B20230165805
open DkLaw

def law : Law :=
  ⟨"B20230165805", "/eli/lta/2023/1658", "BEKH",
   "Bekendtgørelse om obligatorisk digital selvbetjening ved indgivelse af anmodning om anerkendelse som trossamfund eller menighed", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "2", 0⟩, ⟨"§ 6", "3", 2⟩, ⟨"§ 7", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230165805
