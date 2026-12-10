import DkLaw.Basic

namespace DkLaw.D.B20240149405
open DkLaw

def law : Law :=
  ⟨"B20240149405", "/eli/lta/2024/1494", "BEKH",
   "Bekendtgørelse om brevstemmeafgivning i visse botilbud m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 8, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "5", 1⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 3", "17", 1⟩, ⟨"§ 3", "17", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "15", 2⟩, ⟨"§ 6, stk. 2", "15", 3⟩, ⟨"§ 6, stk. 3", "15", 2⟩, ⟨"§ 6, stk. 3", "15", 3⟩, ⟨"§ 8, stk. 3", "1", 5⟩, ⟨"§ 9, stk. 3", "15", 1⟩, ⟨"§ 9, stk. 3", "15", 2⟩, ⟨"§ 9, stk. 3", "15", 3⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 3⟩, ⟨"§ 15, stk. 5", "15", 1⟩, ⟨"§ 15, stk. 5", "15", 2⟩, ⟨"§ 15, stk. 5", "15", 3⟩, ⟨"§ 15, stk. 5", "15", 4⟩, ⟨"§ 15, stk. 8", "9", 0⟩, ⟨"§ 15, stk. 8", "10", 0⟩, ⟨"§ 15, stk. 8", "15", 2⟩, ⟨"§ 15, stk. 8", "15", 3⟩, ⟨"§ 15, stk. 8", "15", 7⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 19, stk. 1", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240149405
