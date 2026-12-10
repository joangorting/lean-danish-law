import DkLaw.Basic

namespace DkLaw.D.B20070009305
open DkLaw

def law : Law :=
  ⟨"B20070009305", "/eli/lta/2007/93", "BEKH",
   "Bekendtgørelse om forhandling af lægemidler til produktionsdyr uden for apotek", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)))) "30" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf)) "36" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf))) "41" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 1, []⟩ .leaf) "44" ⟨"active", 1, []⟩ (.node (.node .leaf "45" ⟨"active", 2, []⟩ .leaf) "46" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 1⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 3", "17", 1⟩, ⟨"§ 3", "17", 2⟩, ⟨"§ 4, stk. 1", "41", 0⟩, ⟨"§ 4, stk. 1", "42", 0⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 8", "4", 1⟩, ⟨"§ 10", "4", 1⟩, ⟨"§ 15", "15", 1⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 2", "3", 0⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 25", "23", 0⟩, ⟨"§ 25", "24", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 33", "1", 1⟩, ⟨"§ 33", "1", 2⟩, ⟨"§ 34", "1", 1⟩, ⟨"§ 34", "1", 2⟩, ⟨"§ 35", "1", 1⟩, ⟨"§ 35", "1", 2⟩, ⟨"§ 37, stk. 1", "36", 0⟩, ⟨"§ 39", "1", 1⟩, ⟨"§ 39", "1", 2⟩, ⟨"§ 41, stk. 1", "1", 1⟩, ⟨"§ 41, stk. 1", "1", 2⟩, ⟨"§ 42", "41", 0⟩, ⟨"§ 42", "1", 1⟩, ⟨"§ 42", "1", 2⟩, ⟨"§ 45, stk. 1", "10", 0⟩, ⟨"§ 45, stk. 1", "11", 1⟩, ⟨"§ 45, stk. 1", "12", 0⟩, ⟨"§ 45, stk. 1", "16", 0⟩, ⟨"§ 45, stk. 1", "18", 0⟩, ⟨"§ 45, stk. 1", "29", 0⟩, ⟨"§ 45, stk. 1", "31", 0⟩, ⟨"§ 45, stk. 1", "41", 0⟩, ⟨"§ 45, stk. 1", "43", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070009305
