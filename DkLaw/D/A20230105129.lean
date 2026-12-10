import DkLaw.Basic

namespace DkLaw.D.A20230105129
open DkLaw

def law : Law :=
  ⟨"A20230105129", "/eli/lta/2023/1051", "LBKH",
   "Bekendtgørelse af lov om jordfordeling og offentligt køb og salg af fast ejendom til jordbrugsmæssige formål m.m. (jordfordelingsloven)", "Jordfordelingsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 8, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)) "22 a" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 5, []⟩ .leaf) "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 6, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "27 a" ⟨"active", 2, []⟩ .leaf) "27 b" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 1, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "6", 0⟩, ⟨"§ 2, stk. 1", "9", 0⟩, ⟨"§ 3, stk. 1", "2", 7⟩, ⟨"§ 4, stk. 1", "4", 4⟩, ⟨"§ 6, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 1", "4", 4⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 3", "1", 0⟩, ⟨"§ 12, stk. 4", "1", 0⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 12, stk. 5", "12", 3⟩, ⟨"§ 13, stk. 2", "16", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 14, stk. 1", "12", 3⟩, ⟨"§ 16, stk. 4", "15", 2⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 19, stk. 1", "11", 0⟩, ⟨"§ 19, stk. 2", "1", 0⟩, ⟨"§ 22 a, stk. 1", "22", 2⟩, ⟨"§ 22 a, stk. 1", "22", 3⟩, ⟨"§ 22 a, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 1", "9", 0⟩, ⟨"§ 23, stk. 2", "6", 1⟩, ⟨"§ 23, stk. 2", "2", 0⟩, ⟨"§ 23, stk. 2", "4", 0⟩, ⟨"§ 23, stk. 2", "6", 0⟩, ⟨"§ 23, stk. 2", "8", 0⟩, ⟨"§ 24, stk. 2", "11", 0⟩, ⟨"§ 24, stk. 2", "18", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 25, stk. 3", "25", 1⟩, ⟨"§ 25, stk. 3", "25", 2⟩, ⟨"§ 26", "2", 8⟩, ⟨"§ 26", "3", 0⟩, ⟨"§ 27, stk. 2", "4", 0⟩, ⟨"§ 27, stk. 2", "6", 0⟩, ⟨"§ 27, stk. 2", "8", 0⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 27 b", "22", 2⟩, ⟨"§ 27 b", "22", 3⟩, ⟨"§ 29, stk. 2", "29", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230105129
