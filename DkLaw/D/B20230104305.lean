import DkLaw.Basic

namespace DkLaw.D.B20230104305
open DkLaw

def law : Law :=
  ⟨"B20230104305", "/eli/lta/2023/1043", "BEKH",
   "Bekendtgørelse om anerkendelse af erhvervsmæssige kvalifikationer erhvervet i udlandet vedrørende udøvelse af erhverv i forbindelse med offshore olie- og gasaktiviteter m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 3", "1", 3⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "1", 1⟩, ⟨"§ 5", "1", 2⟩, ⟨"§ 5", "1", 3⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 1", "1", 3⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "14", 1⟩, ⟨"§ 7, stk. 2", "14", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9, stk. 1", "7", 2⟩, ⟨"§ 9, stk. 2", "1", 1⟩, ⟨"§ 9, stk. 2", "1", 2⟩, ⟨"§ 9, stk. 2", "1", 3⟩, ⟨"§ 9, stk. 3", "7", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 11, stk. 1", "7", 2⟩, ⟨"§ 11, stk. 4", "14", 0⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "7", 2⟩, ⟨"§ 14, stk. 3", "8", 0⟩, ⟨"§ 14, stk. 3", "10", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 15", "3", 0⟩, ⟨"§ 15", "6", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17", "3", 0⟩, ⟨"§ 17", "6", 0⟩, ⟨"§ 19, stk. 1", "4", 4⟩, ⟨"§ 19, stk. 1", "6", 3⟩, ⟨"§ 19, stk. 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230104305
