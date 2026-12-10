import DkLaw.Basic

namespace DkLaw.D.B20180032805
open DkLaw

def law : Law :=
  ⟨"B20180032805", "/eli/lta/2018/328", "BEKH",
   "Bekendtgørelse om sikkerhedsstillelse efter udlændingelovens § 9 q, stk. 6, til dækning af offentlige udgifter til forsørgelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 3", "9", 0⟩, ⟨"§ 3, stk. 3", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "14", 0⟩, ⟨"§ 6, stk. 1", "14", 0⟩, ⟨"§ 6, stk. 2", "15", 0⟩, ⟨"§ 7, stk. 3", "8", 0⟩, ⟨"§ 7, stk. 3", "9", 0⟩, ⟨"§ 7, stk. 4", "8", 0⟩, ⟨"§ 7, stk. 4", "9", 0⟩, ⟨"§ 7, stk. 5", "8", 0⟩, ⟨"§ 7, stk. 7", "7", 5⟩, ⟨"§ 7, stk. 8", "9", 0⟩, ⟨"§ 7, stk. 8", "10", 0⟩, ⟨"§ 7, stk. 8", "12", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "10", 0⟩, ⟨"§ 8", "12", 0⟩, ⟨"§ 8", "13", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 2", "9", 0⟩, ⟨"§ 14, stk. 2", "10", 0⟩, ⟨"§ 14, stk. 2", "12", 0⟩, ⟨"§ 14, stk. 2", "6", 1⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 15, stk. 1", "6", 2⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 15, stk. 2", "6", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180032805
