import DkLaw.Basic

namespace DkLaw.D.B20160086005
open DkLaw

def law : Law :=
  ⟨"B20160086005", "/eli/lta/2016/860", "BEKH",
   "Bekendtgørelse om fredning af Agger Tange m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 5, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 2", "3", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 4", "3", 0⟩, ⟨"§ 18, stk. 4", "5", 0⟩, ⟨"§ 18, stk. 4", "7", 0⟩, ⟨"§ 18, stk. 5", "3", 0⟩, ⟨"§ 18, stk. 5", "5", 0⟩, ⟨"§ 18, stk. 5", "7", 0⟩, ⟨"§ 18, stk. 5", "13", 0⟩, ⟨"§ 18, stk. 5", "14", 0⟩, ⟨"§ 19, stk. 1", "3", 0⟩, ⟨"§ 19, stk. 1", "5", 0⟩, ⟨"§ 19, stk. 1", "7", 0⟩, ⟨"§ 19, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160086005
