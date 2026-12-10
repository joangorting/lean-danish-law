import DkLaw.Basic

namespace DkLaw.D.A20240061630
open DkLaw

def law : Law :=
  ⟨"A20240061630", "/eli/lta/2024/616", "LOVH",
   "Lov om socialt frikort", "Socialfrikortsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 4", "1", 0⟩, ⟨"§ 5, stk. 6", "46", 1⟩, ⟨"§ 5, stk. 7", "1", 0⟩, ⟨"§ 5, stk. 7", "5", 1⟩, ⟨"§ 5, stk. 7", "5", 2⟩, ⟨"§ 5, stk. 7", "5", 3⟩, ⟨"§ 5, stk. 7", "5", 4⟩, ⟨"§ 5, stk. 7", "5", 5⟩, ⟨"§ 5, stk. 7", "5", 6⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 8", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 6", "§ 46", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240061630
