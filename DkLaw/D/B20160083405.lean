import DkLaw.Basic

namespace DkLaw.D.B20160083405
open DkLaw

def law : Law :=
  ⟨"B20160083405", "/eli/lta/2016/834", "BEKH",
   "Bekendtgørelse om vandløbsregulering og -restaurering m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 2, []⟩ .leaf)) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf))) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 17", "5", 0⟩, ⟨"§ 17", "9", 0⟩, ⟨"§ 17", "14", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 21, stk. 1", "12", 1⟩, ⟨"§ 21, stk. 2", "15", 0⟩, ⟨"§ 21, stk. 3", "5", 0⟩, ⟨"§ 21, stk. 3", "6", 0⟩, ⟨"§ 21, stk. 3", "9", 0⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 27, stk. 1", "22", 0⟩, ⟨"§ 28", "12", 0⟩, ⟨"§ 28", "14", 0⟩, ⟨"§ 28", "25", 0⟩, ⟨"§ 28", "26", 0⟩, ⟨"§ 28", "28", 0⟩, ⟨"§ 29, stk. 2", "3", 0⟩, ⟨"§ 29, stk. 2", "4", 0⟩, ⟨"§ 29, stk. 2", "25", 0⟩, ⟨"§ 30, stk. 1", "5", 0⟩, ⟨"§ 30, stk. 1", "9", 0⟩, ⟨"§ 30, stk. 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160083405
