import DkLaw.Basic

namespace DkLaw.D.A20050054930
open DkLaw

def law : Law :=
  ⟨"A20050054930", "/eli/lta/2005/549", "LOVH",
   "Lov om midlertidig binding af kommunernes og amtskommunernes overskudslikviditet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "33 c" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 6", "1", 1⟩, ⟨"§ 1, stk. 6", "1", 2⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "18", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 33 c, stk. 2", "2", 0⟩, ⟨"§ 33 c, stk. 2", "4", 0⟩, ⟨"§ 33 c, stk. 2", "18", 0⟩, ⟨"§ 33 c, stk. 2", "33 c", 1⟩, ⟨"§ 4, stk. 3", "7", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "7", 2⟩, ⟨"§ 4, stk. 4", "7", 2⟩, ⟨"§ 5, stk. 3", "23 c", 0⟩, ⟨"§ 5, stk. 4", "23", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 2", "§ 18", "missing_para"⟩, ⟨"§ 33 c, stk. 2", "§ 18", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 7, stk. 2", "stk_out_of_range"⟩, ⟨"§ 4, stk. 4", "§ 7, stk. 2", "stk_out_of_range"⟩, ⟨"§ 5, stk. 3", "§ 23 c", "missing_para"⟩, ⟨"§ 5, stk. 4", "§ 23", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20050054930
