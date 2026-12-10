import DkLaw.Basic

namespace DkLaw.D.A20210183829
open DkLaw

def law : Law :=
  ⟨"A20210183829", "/eli/lta/2021/1838", "LBKH",
   "Bekendtgørelse af lov om virksomhedsansvarlige læger og tandlæger", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "1", 1⟩, ⟨"§ 4, stk. 4", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 3", "4", 4⟩, ⟨"§ 7, stk. 3", "5", 3⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210183829
