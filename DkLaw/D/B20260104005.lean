import DkLaw.Basic

namespace DkLaw.D.B20260104005
open DkLaw

def law : Law :=
  ⟨"B20260104005", "/eli/lta/2026/1040", "BEKH",
   "Bekendtgørelse om anmeldelse og dokumentation i forbindelse med flytning af jord", "Jordflytningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 3", "2", 0⟩, ⟨"§ 8, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 1", "15", 0⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 1", "6", 1⟩, ⟨"§ 9, stk. 2", "6", 3⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 1", "6", 3⟩, ⟨"§ 10, stk. 1", "14", 0⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 10, stk. 1", "10", 3⟩, ⟨"§ 10, stk. 1", "10", 4⟩, ⟨"§ 10, stk. 1", "10", 5⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 2", "14", 3⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17", "16", 2⟩, ⟨"§ 18, stk. 1", "4", 1⟩, ⟨"§ 18, stk. 1", "4", 2⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 1", "6", 1⟩, ⟨"§ 18, stk. 1", "6", 2⟩, ⟨"§ 18, stk. 1", "6", 3⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 1", "8", 0⟩, ⟨"§ 18, stk. 1", "11", 2⟩, ⟨"§ 18, stk. 1", "11", 3⟩, ⟨"§ 18, stk. 1", "9", 1⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "11", 1⟩, ⟨"§ 18, stk. 1", "11", 4⟩, ⟨"§ 18, stk. 1", "13", 2⟩, ⟨"§ 18, stk. 1", "13", 3⟩, ⟨"§ 18, stk. 1", "11", 5⟩, ⟨"§ 18, stk. 1", "12", 4⟩, ⟨"§ 18, stk. 1", "13", 1⟩, ⟨"§ 18, stk. 1", "12", 1⟩, ⟨"§ 18, stk. 1", "12", 2⟩, ⟨"§ 18, stk. 1", "12", 3⟩, ⟨"§ 18, stk. 1", "13", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260104005
