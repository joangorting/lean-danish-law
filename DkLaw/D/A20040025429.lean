import DkLaw.Basic

namespace DkLaw.D.A20040025429
open DkLaw

def law : Law :=
  ⟨"A20040025429", "/eli/lta/2004/254", "LBKH",
   "Bekendtgørelse af lov om pensionering af civilt personel m.v. i forsvaret (civilarbejderloven)", "Civilarbejderloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 8, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 10, stk. 2", "6", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 10, stk. 2", "2", 1⟩, ⟨"§ 10, stk. 2", "5", 1⟩, ⟨"§ 10, stk. 2", "5", 2⟩, ⟨"§ 10, stk. 2", "6", 3⟩, ⟨"§ 10, stk. 2", "10", 0⟩, ⟨"§ 10, stk. 2", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10, stk. 2", "§ 6, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20040025429
