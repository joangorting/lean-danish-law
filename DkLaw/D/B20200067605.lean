import DkLaw.Basic

namespace DkLaw.D.B20200067605
open DkLaw

def law : Law :=
  ⟨"B20200067605", "/eli/lta/2020/676", "BEKH",
   "Bekendtgørelse om ansvarshavende aktuar i firmapensionskasser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 2", "8", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "8", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 2", "11", 2⟩, ⟨"§ 14, stk. 2", "11", 3⟩, ⟨"§ 14, stk. 2", "11", 4⟩, ⟨"§ 14, stk. 3", "10", 2⟩, ⟨"§ 14, stk. 4", "10", 3⟩, ⟨"§ 14, stk. 5", "14", 4⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "9", 1⟩, ⟨"§ 15, stk. 1", "9", 2⟩, ⟨"§ 15, stk. 1", "10", 1⟩, ⟨"§ 15, stk. 1", "10", 2⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "12", 1⟩, ⟨"§ 15, stk. 1", "12", 2⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 2⟩, ⟨"§ 15, stk. 1", "14", 3⟩, ⟨"§ 15, stk. 1", "14", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200067605
