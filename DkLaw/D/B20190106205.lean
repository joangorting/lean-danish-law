import DkLaw.Basic

namespace DkLaw.D.B20190106205
open DkLaw

def law : Law :=
  ⟨"B20190106205", "/eli/lta/2019/1062", "BEKH",
   "Bekendtgørelse om forberedelseskursus for visse udlændinge", "FIF-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 10, stk. 1", "11", 2⟩, ⟨"§ 11, stk. 3", "10", 2⟩, ⟨"§ 12, stk. 3", "10", 2⟩, ⟨"§ 16, stk. 1", "9", 2⟩, ⟨"§ 18, stk. 1", "12", 1⟩, ⟨"§ 19, stk. 2", "15", 0⟩, ⟨"§ 19, stk. 2", "12", 0⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 4", "21", 2⟩, ⟨"§ 22", "21", 3⟩, ⟨"§ 22", "21", 5⟩, ⟨"§ 22", "23", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190106205
