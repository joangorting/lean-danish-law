import DkLaw.Basic

namespace DkLaw.D.A20190093529
open DkLaw

def law : Law :=
  ⟨"A20190093529", "/eli/lta/2019/935", "LBKH",
   "Bekendtgørelse af lov om kommunal indkomstskat", "Kommuneskatteloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "12 a" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 2, []⟩ (.node .leaf "14" ⟨"active", 1, []⟩ .leaf))) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "16 a" ⟨"repealed", 0, []⟩ (.node .leaf "16 b" ⟨"repealed", 0, []⟩ .leaf)) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "17 a" ⟨"repealed", 0, []⟩ .leaf) "17 b" ⟨"repealed", 0, []⟩ (.node .leaf "17 c" ⟨"repealed", 0, []⟩ .leaf)))) "17 d" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 7, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "3 a" ⟨"repealed", 0, []⟩ (.node .leaf "4" ⟨"repealed", 0, []⟩ .leaf))) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "6 a" ⟨"repealed", 0, []⟩ (.node .leaf "7" ⟨"active", 4, []⟩ .leaf)) "7 a" ⟨"repealed", 0, []⟩ (.node (.node .leaf "8" ⟨"repealed", 0, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 3", "2", 6⟩, ⟨"§ 2, stk. 4", "3", 0⟩, ⟨"§ 2, stk. 4", "2", 0⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 6", "7", 1⟩, ⟨"§ 7, stk. 2", "15", 0⟩, ⟨"§ 7, stk. 2", "16", 1⟩, ⟨"§ 7, stk. 2", "16", 2⟩, ⟨"§ 7, stk. 2", "16", 3⟩, ⟨"§ 7, stk. 2", "16", 4⟩, ⟨"§ 7, stk. 3", "15", 0⟩, ⟨"§ 7, stk. 3", "16", 4⟩, ⟨"§ 10, stk. 3", "12", 1⟩, ⟨"§ 11, stk. 1", "10", 3⟩, ⟨"§ 11, stk. 1", "10", 2⟩, ⟨"§ 11, stk. 2", "12 a", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 3", "12", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "12 a", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12 a, stk. 1", "11", 3⟩, ⟨"§ 12 a, stk. 1", "12", 1⟩, ⟨"§ 12 a, stk. 1", "12", 3⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 16, stk. 3", "15", 0⟩, ⟨"§ 16, stk. 4", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190093529
