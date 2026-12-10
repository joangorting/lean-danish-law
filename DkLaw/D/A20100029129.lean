import DkLaw.Basic

namespace DkLaw.D.A20100029129
open DkLaw

def law : Law :=
  ⟨"A20100029129", "/eli/lta/2010/291", "LBKH",
   "Bekendtgørelse af lov om varsling m.v. i forbindelse med afskedigelser af større omfang", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 5", "7", 1⟩, ⟨"§ 1, stk. 5", "8", 0⟩, ⟨"§ 1, stk. 5", "11", 2⟩, ⟨"§ 1, stk. 6", "8", 0⟩, ⟨"§ 1, stk. 6", "11", 0⟩, ⟨"§ 1, stk. 7", "6", 2⟩, ⟨"§ 1, stk. 7", "7", 0⟩, ⟨"§ 2", "7", 0⟩, ⟨"§ 2", "8", 0⟩, ⟨"§ 2", "11", 0⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 4", "5", 0⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 10", "5", 1⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 2", "2", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 1", "16", 0⟩, ⟨"§ 15, stk. 1", "18", 0⟩, ⟨"§ 16", "7", 1⟩, ⟨"§ 16", "5", 0⟩, ⟨"§ 17", "8", 0⟩, ⟨"§ 17", "7", 0⟩, ⟨"§ 18", "11", 2⟩, ⟨"§ 18", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20100029129
