import DkLaw.Basic

namespace DkLaw.D.B20260082105
open DkLaw

def law : Law :=
  ⟨"B20260082105", "/eli/lta/2026/821", "BEKH",
   "Bekendtgørelse om befordringsrabat til uddannelsessøgende i ungdomsuddannelser m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 10, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 7, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 8, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 7, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "26", 2⟩, ⟨"§ 4, stk. 1", "11", 2⟩, ⟨"§ 4, stk. 4", "2", 2⟩, ⟨"§ 5", "2", 4⟩, ⟨"§ 6", "2", 4⟩, ⟨"§ 8, stk. 7", "8", 4⟩, ⟨"§ 8, stk. 7", "8", 6⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 3", "10", 2⟩, ⟨"§ 12, stk. 8", "7", 0⟩, ⟨"§ 12, stk. 8", "12", 6⟩, ⟨"§ 12, stk. 9", "12", 1⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 3", "9", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "26", 2⟩, ⟨"§ 17, stk. 6", "17", 5⟩, ⟨"§ 18, stk. 2", "2", 4⟩, ⟨"§ 22, stk. 1", "20", 1⟩, ⟨"§ 23, stk. 2", "30", 2⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 25, stk. 6", "7", 0⟩, ⟨"§ 25, stk. 7", "25", 1⟩, ⟨"§ 28, stk. 1", "3", 0⟩, ⟨"§ 29, stk. 2", "2", 4⟩, ⟨"§ 29, stk. 2", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 12, stk. 3", "§ 10, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260082105
