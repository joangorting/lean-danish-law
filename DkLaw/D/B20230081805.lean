import DkLaw.Basic

namespace DkLaw.D.B20230081805
open DkLaw

def law : Law :=
  ⟨"B20230081805", "/eli/lta/2023/818", "BEKH",
   "Bekendtgørelse om dyrevelfærdsmæssige mindstekrav til hold af æglæggende høner, hønniker og forældredyr m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node (.node .leaf "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)))) "30" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf)) "36" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 2, []⟩ .leaf))) "41" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 1, []⟩ .leaf) "44" ⟨"active", 1, []⟩ (.node (.node .leaf "45" ⟨"active", 2, []⟩ .leaf) "46" ⟨"active", 3, []⟩ .leaf)) "47" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 1, stk. 3", "27", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 19, stk. 2", "20", 0⟩, ⟨"§ 19, stk. 2", "19", 3⟩, ⟨"§ 19, stk. 2", "19", 4⟩, ⟨"§ 20", "19", 3⟩, ⟨"§ 20", "19", 4⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 45, stk. 1", "47", 2⟩, ⟨"§ 45, stk. 1", "4", 0⟩, ⟨"§ 45, stk. 1", "13", 0⟩, ⟨"§ 45, stk. 1", "15", 0⟩, ⟨"§ 45, stk. 1", "34", 0⟩, ⟨"§ 46, stk. 1", "3", 0⟩, ⟨"§ 46, stk. 1", "4", 0⟩, ⟨"§ 46, stk. 1", "5", 2⟩, ⟨"§ 46, stk. 1", "6", 0⟩, ⟨"§ 46, stk. 1", "7", 1⟩, ⟨"§ 46, stk. 2", "46", 1⟩, ⟨"§ 47, stk. 3", "3", 0⟩, ⟨"§ 47, stk. 4", "45", 0⟩, ⟨"§ 47, stk. 5", "4", 0⟩, ⟨"§ 47, stk. 5", "27", 0⟩, ⟨"§ 47, stk. 6", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230081805
