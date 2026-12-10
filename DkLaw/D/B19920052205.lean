import DkLaw.Basic

namespace DkLaw.D.B19920052205
open DkLaw

def law : Law :=
  ⟨"B19920052205", "/eli/lta/1992/522", "BEKH",
   "Bekendtgørelse om ansættelsesvilkår for tjenestemandslignende ansatte ved erhvervsskoler, skolehjem, private seminarier, handelshøjskoler, handelshøjskoleafdelinger og teknika (* 1)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 7, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 7, []⟩ .leaf) "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 10, []⟩ .leaf)))) "27" ⟨"active", 4, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "33" ⟨"active", 4, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 13", "28", 0⟩, ⟨"§ 13", "29", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 17, stk. 4", "19", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 1", "17", 0⟩, ⟨"§ 22", "28", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "22", 0⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 23, stk. 6", "23", 1⟩, ⟨"§ 23, stk. 6", "23", 2⟩, ⟨"§ 23, stk. 6", "23", 3⟩, ⟨"§ 23, stk. 7", "23", 5⟩, ⟨"§ 23, stk. 7", "23", 6⟩, ⟨"§ 24, stk. 1", "23", 5⟩, ⟨"§ 24, stk. 1", "15", 0⟩, ⟨"§ 24, stk. 1", "17", 0⟩, ⟨"§ 24, stk. 3", "23", 5⟩, ⟨"§ 26, stk. 1", "28", 0⟩, ⟨"§ 26, stk. 10", "16", 6⟩, ⟨"§ 27, stk. 4", "24", 3⟩, ⟨"§ 27, stk. 4", "25", 0⟩, ⟨"§ 27, stk. 4", "26", 0⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 1", "9", 3⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 31, stk. 2", "36", 2⟩, ⟨"§ 32, stk. 2", "32", 1⟩, ⟨"§ 33, stk. 3", "33", 1⟩, ⟨"§ 35", "32", 0⟩, ⟨"§ 35", "34", 0⟩, ⟨"§ 36, stk. 1", "8", 2⟩, ⟨"§ 38, stk. 3", "27", 0⟩, ⟨"§ 38, stk. 3", "29", 4⟩, ⟨"§ 38, stk. 3", "30", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 38, stk. 3", "§ 29, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19920052205
