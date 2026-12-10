import DkLaw.Basic

namespace DkLaw.D.A20220120329
open DkLaw

def law : Law :=
  ⟨"A20220120329", "/eli/lta/2022/1203", "LBKH",
   "Bekendtgørelse af økologiloven", "Økologiloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"repealed", 0, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "15 a" ⟨"active", 3, []⟩ .leaf))) "15 b" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15 c" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf)) "17 a" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "18 a" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "20 a" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf))) "27" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"repealed", 0, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"repealed", 0, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 24, stk. 1", "13", 1⟩, ⟨"§ 24, stk. 1", "20", 0⟩, ⟨"§ 24, stk. 1", "21", 0⟩, ⟨"§ 24, stk. 1", "23", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26, stk. 3", "26", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20220120329
