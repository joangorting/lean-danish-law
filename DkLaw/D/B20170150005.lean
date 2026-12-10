import DkLaw.Basic

namespace DkLaw.D.B20170150005
open DkLaw

def law : Law :=
  ⟨"B20170150005", "/eli/lta/2017/1500", "BEKH",
   "Bekendtgørelse om håndtering af udvindingsaffald", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "9", 0⟩, ⟨"§ 2, stk. 2", "10", 0⟩, ⟨"§ 2, stk. 2", "12", 5⟩, ⟨"§ 2, stk. 2", "14", 0⟩, ⟨"§ 2, stk. 2", "15", 0⟩, ⟨"§ 2, stk. 3", "4", 0⟩, ⟨"§ 3", "11", 0⟩, ⟨"§ 5, stk. 2", "9", 0⟩, ⟨"§ 5, stk. 2", "10", 0⟩, ⟨"§ 5, stk. 2", "11", 0⟩, ⟨"§ 5, stk. 3", "12", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 6, stk. 1", "11", 0⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 7, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 1", "16", 3⟩, ⟨"§ 10, stk. 2", "16", 2⟩, ⟨"§ 10, stk. 2", "16", 3⟩, ⟨"§ 11, stk. 1", "5", 2⟩, ⟨"§ 11, stk. 2", "6", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "5", 3⟩, ⟨"§ 12, stk. 2", "5", 3⟩, ⟨"§ 12, stk. 3", "5", 3⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 12, stk. 5", "5", 3⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 16, stk. 3", "7", 0⟩, ⟨"§ 16, stk. 4", "15", 0⟩, ⟨"§ 16, stk. 5", "16", 3⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 22, stk. 2", "14", 0⟩, ⟨"§ 22, stk. 2", "24", 0⟩, ⟨"§ 27, stk. 1", "5", 0⟩, ⟨"§ 27, stk. 1", "9", 1⟩, ⟨"§ 27, stk. 1", "14", 0⟩, ⟨"§ 27, stk. 1", "15", 0⟩, ⟨"§ 27, stk. 1", "16", 2⟩, ⟨"§ 30", "5", 0⟩, ⟨"§ 30", "8", 0⟩, ⟨"§ 30", "9", 1⟩, ⟨"§ 30", "10", 1⟩, ⟨"§ 30", "11", 0⟩, ⟨"§ 30", "12", 1⟩, ⟨"§ 30", "16", 2⟩, ⟨"§ 30", "17", 0⟩, ⟨"§ 30", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170150005
