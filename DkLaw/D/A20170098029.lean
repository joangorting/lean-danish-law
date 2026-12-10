import DkLaw.Basic

namespace DkLaw.D.A20170098029
open DkLaw

def law : Law :=
  ⟨"A20170098029", "/eli/lta/2017/980", "LBKH",
   "Bekendtgørelse af lov om aktindsigt i miljøoplysninger", "Miljøoplysningsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node .leaf "4 a" ⟨"active", 1, []⟩ .leaf) "4 b" ⟨"active", 4, []⟩ (.node .leaf "4 c" ⟨"active", 1, []⟩ .leaf))) "4 d" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "5 a" ⟨"active", 2, []⟩ (.node .leaf "5 b" ⟨"active", 2, []⟩ .leaf)) "5 c" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "5 a", 0⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 4", "4 a", 0⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4 a", "1", 2⟩, ⟨"§ 4 a", "1", 1⟩, ⟨"§ 4 c", "1", 1⟩, ⟨"§ 4 c", "1", 2⟩, ⟨"§ 4 d, stk. 1", "1", 1⟩, ⟨"§ 4 d, stk. 1", "1", 2⟩, ⟨"§ 4 d, stk. 2", "1", 1⟩, ⟨"§ 4 d, stk. 2", "1", 2⟩, ⟨"§ 4 d, stk. 2", "3", 0⟩, ⟨"§ 5 b, stk. 1", "1", 1⟩, ⟨"§ 5 b, stk. 1", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170098029
