import DkLaw.Basic

namespace DkLaw.D.B20220102205
open DkLaw

def law : Law :=
  ⟨"B20220102205", "/eli/lta/2022/1022", "BEKH",
   "Bekendtgørelse om adgangen til besøg m.v. til indsatte, der udstår fængselsstraf eller forvaring i kriminalforsorgens institutioner (besøgsbekendtgørelsen)", "Besøgsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 6, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "26", 1⟩, ⟨"§ 4, stk. 5", "26", 2⟩, ⟨"§ 6, stk. 5", "4", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 2", "10", 3⟩, ⟨"§ 13, stk. 3", "11", 0⟩, ⟨"§ 14", "11", 0⟩, ⟨"§ 15, stk. 5", "15", 3⟩, ⟨"§ 15, stk. 5", "15", 4⟩, ⟨"§ 17, stk. 2", "16", 2⟩, ⟨"§ 21", "23", 0⟩, ⟨"§ 22", "23", 0⟩, ⟨"§ 24", "1", 0⟩, ⟨"§ 24", "3", 0⟩, ⟨"§ 24", "4", 1⟩, ⟨"§ 24", "4", 2⟩, ⟨"§ 24", "4", 4⟩, ⟨"§ 24", "5", 0⟩, ⟨"§ 24", "7", 0⟩, ⟨"§ 24", "8", 1⟩, ⟨"§ 24", "8", 3⟩, ⟨"§ 24", "9", 2⟩, ⟨"§ 24", "10", 2⟩, ⟨"§ 24", "10", 3⟩, ⟨"§ 24", "12", 0⟩, ⟨"§ 24", "13", 1⟩, ⟨"§ 24", "13", 2⟩, ⟨"§ 24", "15", 0⟩, ⟨"§ 24", "19", 0⟩, ⟨"§ 24", "25", 0⟩, ⟨"§ 24", "26", 0⟩, ⟨"§ 26, stk. 1", "4", 0⟩, ⟨"§ 26, stk. 1", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220102205
