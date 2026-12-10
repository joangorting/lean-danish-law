import DkLaw.Basic

namespace DkLaw.D.A20180069430
open DkLaw

def law : Law :=
  ⟨"A20180069430", "/eli/lta/2018/694", "LOVH",
   "Lov om projektering og anlæg af et vildsvinehegn langs den dansk-tyske landegrænse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "3", 2⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 2", "25", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 25", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20180069430
