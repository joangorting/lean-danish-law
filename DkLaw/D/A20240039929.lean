import DkLaw.Basic

namespace DkLaw.D.A20240039929
open DkLaw

def law : Law :=
  ⟨"A20240039929", "/eli/lta/2024/399", "LBKH",
   "Bekendtgørelse af lov om forbud mod forskelsbehandling på arbejdsmarkedet m.v.", "Forskelsbehandlingsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "2 a" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf))) "5 a" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "5 b" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "6 a" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)) "7 a" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "8 a" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "2 a", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5 a, stk. 1", "2", 0⟩, ⟨"§ 5 a, stk. 1", "5", 0⟩, ⟨"§ 5 a, stk. 2", "1", 1⟩, ⟨"§ 5 a, stk. 2", "2", 0⟩, ⟨"§ 5 a, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6 a", "2", 0⟩, ⟨"§ 6 a", "5", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7 a", "2", 0⟩, ⟨"§ 7 a", "4", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8 a", "7", 2⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 4", "2", 0⟩, ⟨"§ 9, stk. 4", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240039929
