import DkLaw.Basic

namespace DkLaw.D.B20230182505
open DkLaw

def law : Law :=
  ⟨"B20230182505", "/eli/lta/2023/1825", "BEKH",
   "Bekendtgørelse om integrationsgrunduddannelse efter lov om integrationsgrunduddannelse (igu)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 6, []⟩ .leaf)) "14" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 12, []⟩ .leaf) "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 7, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 1", "12", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 3", "12", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 1", "12", 3⟩, ⟨"§ 12, stk. 2", "6", 1⟩, ⟨"§ 12, stk. 3", "6", 1⟩, ⟨"§ 13, stk. 1", "13", 3⟩, ⟨"§ 13, stk. 1", "13", 4⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 6", "13", 3⟩, ⟨"§ 13, stk. 6", "13", 4⟩, ⟨"§ 13, stk. 6", "13", 5⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 5", "15", 2⟩, ⟨"§ 15, stk. 7", "15", 6⟩, ⟨"§ 15, stk. 8", "15", 7⟩, ⟨"§ 15, stk. 9", "15", 7⟩, ⟨"§ 15, stk. 12", "15", 1⟩, ⟨"§ 15, stk. 12", "15", 2⟩, ⟨"§ 15, stk. 12", "15", 3⟩, ⟨"§ 15, stk. 12", "15", 4⟩, ⟨"§ 15, stk. 12", "15", 5⟩, ⟨"§ 15, stk. 12", "15", 6⟩, ⟨"§ 15, stk. 12", "15", 7⟩, ⟨"§ 15, stk. 12", "15", 8⟩, ⟨"§ 15, stk. 12", "15", 9⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 5", "16", 4⟩, ⟨"§ 17, stk. 2", "47", 6⟩, ⟨"§ 17, stk. 2", "5", 0⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 17, stk. 2", "§ 47", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230182505
