import DkLaw.Basic

namespace DkLaw.D.B20200113405
open DkLaw

def law : Law :=
  ⟨"B20200113405", "/eli/lta/2020/1134", "BEKH",
   "Bekendtgørelse om kompensation for faste omkostninger på Erhvervsministeriets område til foreninger, selvejende institutioner og fonde m.v. med primært offentlig finansiering, der er i økonomisk krise", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 6, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "5", 2⟩, ⟨"§ 1, stk. 1", "5", 3⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4", "7", 2⟩, ⟨"§ 4", "7", 1⟩, ⟨"§ 4", "10", 1⟩, ⟨"§ 4", "6", 3⟩, ⟨"§ 4", "9", 3⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "5", 7⟩, ⟨"§ 7, stk. 3", "11", 1⟩, ⟨"§ 7, stk. 3", "11", 2⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 2", "11", 0⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "6", 2⟩, ⟨"§ 10, stk. 1", "11", 1⟩, ⟨"§ 10, stk. 1", "11", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "8", 2⟩, ⟨"§ 10, stk. 3", "8", 3⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 2", "8", 2⟩, ⟨"§ 12, stk. 5", "12", 4⟩, ⟨"§ 12, stk. 6", "12", 5⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 3", "5", 7⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 2", "10", 0⟩, ⟨"§ 14, stk. 2", "12", 2⟩, ⟨"§ 14, stk. 2", "12", 3⟩, ⟨"§ 14, stk. 2", "12", 4⟩, ⟨"§ 14, stk. 2", "5", 2⟩, ⟨"§ 14, stk. 2", "5", 3⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16", "11", 1⟩, ⟨"§ 16", "11", 2⟩, ⟨"§ 16", "14", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200113405
