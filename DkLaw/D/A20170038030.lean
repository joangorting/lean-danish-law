import DkLaw.Basic

namespace DkLaw.D.A20170038030
open DkLaw

def law : Law :=
  ⟨"A20170038030", "/eli/lta/2017/380", "LOVH",
   "Lov om stedbestemt information", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 16, stk. 1", "3", 1⟩, ⟨"§ 17, stk. 1", "7", 1⟩, ⟨"§ 18, stk. 2", "7", 1⟩, ⟨"§ 22, stk. 2", "1", 0⟩, ⟨"§ 22, stk. 2", "2", 0⟩, ⟨"§ 22, stk. 2", "3", 1⟩, ⟨"§ 22, stk. 2", "4", 0⟩, ⟨"§ 22, stk. 2", "7", 0⟩, ⟨"§ 22, stk. 2", "11", 0⟩, ⟨"§ 22, stk. 2", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170038030
