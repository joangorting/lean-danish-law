import DkLaw.Basic

namespace DkLaw.D.A20240061730
open DkLaw

def law : Law :=
  ⟨"A20240061730", "/eli/lta/2024/617", "LOVH",
   "Lov om anlæg af ny vejforbindelse mellem Tingbjerg og Husum i Københavns Kommune", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 5", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 2", "1", 1⟩, ⟨"§ 6, stk. 3", "1", 1⟩, ⟨"§ 6, stk. 4", "1", 1⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 2", "1", 1⟩, ⟨"§ 7, stk. 3", "1", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 9", "1", 1⟩, ⟨"§ 10, stk. 1", "1", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240061730
