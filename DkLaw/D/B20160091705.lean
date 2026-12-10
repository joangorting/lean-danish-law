import DkLaw.Basic

namespace DkLaw.D.B20160091705
open DkLaw

def law : Law :=
  ⟨"B20160091705", "/eli/lta/2016/917", "BEKH",
   "Bekendtgørelse om badevand og badeområder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 8, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "1", 5⟩, ⟨"§ 5, stk. 2", "8", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 7", "11", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 6", "10", 0⟩, ⟨"§ 11, stk. 7", "11", 3⟩, ⟨"§ 11, stk. 7", "11", 4⟩, ⟨"§ 11, stk. 7", "11", 5⟩, ⟨"§ 11, stk. 8", "10", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 1", "12", 2⟩, ⟨"§ 14, stk. 3", "13", 0⟩, ⟨"§ 15, stk. 4", "15", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160091705
