import DkLaw.Basic

namespace DkLaw.D.A20190035329
open DkLaw

def law : Law :=
  ⟨"A20190035329", "/eli/lta/2019/353", "LBKH",
   "Bekendtgørelse af konkursskatteloven", "Konkursskatteloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 7, []⟩ .leaf) "12 a" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"repealed", 0, []⟩ (.node (.node .leaf "17" ⟨"repealed", 0, []⟩ .leaf) "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 2", "13", 0⟩, ⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 1, stk. 3", "12", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 11, stk. 4", "8", 0⟩, ⟨"§ 11, stk. 4", "9", 2⟩, ⟨"§ 12 a, stk. 3", "11", 2⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 18, stk. 1", "15", 1⟩, ⟨"§ 18, stk. 1", "15", 3⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 1", "15", 2⟩, ⟨"§ 19, stk. 1", "20", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190035329
