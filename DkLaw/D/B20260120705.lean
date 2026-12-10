import DkLaw.Basic

namespace DkLaw.D.B20260120705
open DkLaw

def law : Law :=
  ⟨"B20260120705", "/eli/lta/2026/1207", "BEKH",
   "Bekendtgørelse om medicinsk udstyr m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 6, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 8, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 2", "8", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "13", 0⟩, ⟨"§ 12, stk. 4", "14", 0⟩, ⟨"§ 12, stk. 5", "12", 6⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 19, stk. 1", "3", 1⟩, ⟨"§ 19, stk. 1", "4", 1⟩, ⟨"§ 19, stk. 1", "7", 0⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 1", "11", 1⟩, ⟨"§ 19, stk. 1", "13", 1⟩, ⟨"§ 19, stk. 1", "13", 3⟩, ⟨"§ 19, stk. 1", "14", 1⟩, ⟨"§ 19, stk. 1", "14", 3⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 1", "16", 1⟩, ⟨"§ 19, stk. 1", "16", 4⟩, ⟨"§ 19, stk. 1", "16", 5⟩, ⟨"§ 19, stk. 1", "16", 6⟩, ⟨"§ 19, stk. 1", "16", 7⟩, ⟨"§ 19, stk. 1", "17", 2⟩, ⟨"§ 19, stk. 1", "17", 3⟩, ⟨"§ 19, stk. 1", "17", 4⟩, ⟨"§ 19, stk. 1", "17", 5⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260120705
