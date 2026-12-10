import DkLaw.Basic

namespace DkLaw.D.B20220019905
open DkLaw

def law : Law :=
  ⟨"B20220019905", "/eli/lta/2022/199", "BEKH",
   "Bekendtgørelse om regulering af luftforurening fra fyringsanlæg til fast brændsel under 1 MW", "Brændeovnsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 5⟩, ⟨"§ 1, stk. 2", "7", 2⟩, ⟨"§ 1, stk. 2", "7", 3⟩, ⟨"§ 1, stk. 2", "11", 0⟩, ⟨"§ 1, stk. 2", "12", 0⟩, ⟨"§ 1, stk. 2", "15", 0⟩, ⟨"§ 1, stk. 2", "16", 0⟩, ⟨"§ 1, stk. 2", "17", 0⟩, ⟨"§ 1, stk. 2", "18", 0⟩, ⟨"§ 1, stk. 3", "4", 6⟩, ⟨"§ 1, stk. 3", "6", 0⟩, ⟨"§ 1, stk. 3", "7", 2⟩, ⟨"§ 1, stk. 3", "7", 4⟩, ⟨"§ 1, stk. 3", "10", 0⟩, ⟨"§ 1, stk. 3", "15", 0⟩, ⟨"§ 1, stk. 3", "16", 0⟩, ⟨"§ 1, stk. 3", "17", 0⟩, ⟨"§ 1, stk. 3", "18", 0⟩, ⟨"§ 2", "7", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 3", "6", 1⟩, ⟨"§ 3", "7", 1⟩, ⟨"§ 4, stk. 2", "8", 0⟩, ⟨"§ 4, stk. 5", "1", 2⟩, ⟨"§ 4, stk. 6", "1", 3⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 7, stk. 3", "4", 5⟩, ⟨"§ 7, stk. 4", "4", 6⟩, ⟨"§ 11, stk. 3", "8", 0⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 2", "11", 1⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 1", "6", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 1", "7", 1⟩, ⟨"§ 18, stk. 1", "7", 2⟩, ⟨"§ 18, stk. 1", "7", 3⟩, ⟨"§ 18, stk. 1", "7", 4⟩, ⟨"§ 18, stk. 1", "8", 0⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 1", "11", 0⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 1", "13", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 2", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220019905
