import DkLaw.Basic

namespace DkLaw.D.B20150084205
open DkLaw

def law : Law :=
  ⟨"B20150084205", "/eli/lta/2015/842", "BEKH",
   "Bekendtgørelse om beskyttelse mod støjbelastning m.v. i forbindelse med offshore olie- og gasaktiviteter m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "19", 0⟩, ⟨"§ 5, stk. 2", "10", 2⟩, ⟨"§ 5, stk. 2", "10", 3⟩, ⟨"§ 5, stk. 2", "10", 1⟩, ⟨"§ 7, stk. 2", "18", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "9", 1⟩, ⟨"§ 8, stk. 1", "10", 1⟩, ⟨"§ 8, stk. 1", "10", 2⟩, ⟨"§ 8, stk. 1", "10", 3⟩, ⟨"§ 8, stk. 1", "16", 0⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 1", "5", 2⟩, ⟨"§ 10, stk. 1", "12", 0⟩, ⟨"§ 10, stk. 1", "17", 1⟩, ⟨"§ 10, stk. 2", "5", 2⟩, ⟨"§ 10, stk. 2", "13", 0⟩, ⟨"§ 10, stk. 2", "17", 2⟩, ⟨"§ 10, stk. 3", "5", 2⟩, ⟨"§ 10, stk. 3", "12", 0⟩, ⟨"§ 10, stk. 3", "13", 0⟩, ⟨"§ 10, stk. 3", "17", 1⟩, ⟨"§ 10, stk. 3", "17", 2⟩, ⟨"§ 11, stk. 1", "9", 1⟩, ⟨"§ 11, stk. 2", "9", 1⟩, ⟨"§ 12", "10", 1⟩, ⟨"§ 12", "10", 3⟩, ⟨"§ 13", "10", 2⟩, ⟨"§ 13", "10", 3⟩, ⟨"§ 13", "9", 1⟩, ⟨"§ 13", "10", 1⟩, ⟨"§ 13", "7", 0⟩, ⟨"§ 13", "18", 0⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 13", "16", 0⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "10", 1⟩, ⟨"§ 14, stk. 1", "10", 3⟩, ⟨"§ 14, stk. 4", "10", 2⟩, ⟨"§ 14, stk. 4", "10", 3⟩, ⟨"§ 14, stk. 4", "7", 1⟩, ⟨"§ 14, stk. 4", "7", 2⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 1", "14", 3⟩, ⟨"§ 16, stk. 2", "7", 1⟩, ⟨"§ 17, stk. 1", "10", 1⟩, ⟨"§ 17, stk. 1", "10", 3⟩, ⟨"§ 17, stk. 2", "10", 1⟩, ⟨"§ 17, stk. 2", "10", 3⟩, ⟨"§ 17, stk. 2", "10", 2⟩, ⟨"§ 18, stk. 2", "2", 0⟩, ⟨"§ 18, stk. 2", "9", 1⟩, ⟨"§ 18, stk. 2", "10", 1⟩, ⟨"§ 18, stk. 2", "10", 2⟩, ⟨"§ 18, stk. 2", "10", 3⟩, ⟨"§ 20, stk. 1", "5", 0⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "18", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "7", 0⟩, ⟨"§ 20, stk. 3", "18", 0⟩, ⟨"§ 20, stk. 3", "19", 0⟩, ⟨"§ 22, stk. 1", "3", 0⟩, ⟨"§ 22, stk. 1", "7", 0⟩, ⟨"§ 22, stk. 1", "8", 1⟩, ⟨"§ 22, stk. 1", "9", 0⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "16", 1⟩, ⟨"§ 22, stk. 1", "17", 0⟩, ⟨"§ 22, stk. 1", "20", 0⟩, ⟨"§ 24", "2", 0⟩, ⟨"§ 24", "18", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150084205
