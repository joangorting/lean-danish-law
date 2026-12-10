import DkLaw.Basic

namespace DkLaw.D.B20170119105
open DkLaw

def law : Law :=
  ⟨"B20170119105", "/eli/lta/2017/1191", "BEKH",
   "Bekendtgørelse om bivirkningsovervågning af lægemidler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 12, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 6, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 10, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 2", "9", 0⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 8", "8", 7⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "4", 6⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 14, stk. 1", "4", 1⟩, ⟨"§ 14, stk. 1", "4", 2⟩, ⟨"§ 14, stk. 1", "4", 4⟩, ⟨"§ 14, stk. 1", "4", 5⟩, ⟨"§ 14, stk. 1", "4", 6⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 1", "8", 1⟩, ⟨"§ 14, stk. 1", "8", 2⟩, ⟨"§ 14, stk. 1", "8", 3⟩, ⟨"§ 14, stk. 1", "8", 4⟩, ⟨"§ 14, stk. 1", "8", 5⟩, ⟨"§ 14, stk. 1", "9", 1⟩, ⟨"§ 14, stk. 1", "9", 3⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 3", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170119105
