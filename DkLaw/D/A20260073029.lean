import DkLaw.Basic

namespace DkLaw.D.A20260073029
open DkLaw

def law : Law :=
  ⟨"A20260073029", "/eli/lta/2026/730", "LBKH",
   "Bekendtgørelse af lov om akkreditering af videregående uddannelsesinstitutioner", "Akkrediteringsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 6, []⟩ .leaf))) "18 a" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18 b" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"repealed", 0, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 4, []⟩ .leaf) "23 a" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "26 a" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 4, []⟩ (.node .leaf "28" ⟨"active", 2, []⟩ .leaf)) "29" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "30" ⟨"active", 4, []⟩ .leaf) "31" ⟨"active", 4, []⟩ (.node .leaf "32" ⟨"repealed", 0, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf) "5 a" ⟨"repealed", 0, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "6 a" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 5, []⟩ (.node .leaf "9 a" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 5", "8", 2⟩, ⟨"§ 9, stk. 1", "18", 0⟩, ⟨"§ 9, stk. 1", "21", 0⟩, ⟨"§ 9, stk. 1", "6 a", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 9 a, stk. 2", "9 a", 1⟩, ⟨"§ 10, stk. 1", "6 a", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 2", "10", 3⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 2", "6 a", 2⟩, ⟨"§ 11, stk. 2", "8", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 5", "14", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 2", "18", 0⟩, ⟨"§ 18, stk. 4", "9", 4⟩, ⟨"§ 18, stk. 5", "18", 3⟩, ⟨"§ 18, stk. 6", "18", 4⟩, ⟨"§ 21, stk. 1", "18", 3⟩, ⟨"§ 21, stk. 1", "18", 4⟩, ⟨"§ 21, stk. 3", "14", 0⟩, ⟨"§ 23, stk. 2", "8", 0⟩, ⟨"§ 23 a, stk. 2", "18", 0⟩, ⟨"§ 23 a, stk. 2", "23 a", 1⟩, ⟨"§ 24, stk. 1", "27", 3⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25", "27", 3⟩, ⟨"§ 25", "14", 0⟩, ⟨"§ 27, stk. 2", "26", 0⟩, ⟨"§ 27, stk. 3", "24", 0⟩, ⟨"§ 27, stk. 3", "25", 0⟩, ⟨"§ 27, stk. 4", "26 a", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 1⟩, ⟨"§ 30, stk. 4", "4", 0⟩, ⟨"§ 31, stk. 1", "14", 0⟩, ⟨"§ 31, stk. 2", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260073029
