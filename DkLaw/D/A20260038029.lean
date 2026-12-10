import DkLaw.Basic

namespace DkLaw.D.A20260038029
open DkLaw

def law : Law :=
  ⟨"A20260038029", "/eli/lta/2026/380", "LBKH",
   "Bekendtgørelse af lov om betaling for visse uddannelsesaktiviteter i forbindelse med lov om en aktiv beskæftigelsesindsats m.m.", "Betalingsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "3" ⟨"repealed", 0, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "4 a" ⟨"active", 1, []⟩ .leaf))) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "7 a" ⟨"repealed", 0, []⟩ .leaf)) "7 b" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 1, stk. 2", "16", 2⟩, ⟨"§ 1, stk. 2", "16", 0⟩, ⟨"§ 1, stk. 2", "20", 0⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 1", "4", 1⟩, ⟨"§ 2, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4 a", "2", 1⟩, ⟨"§ 4 a", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "1", 3⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 7 b, stk. 1", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 16", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 16", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260038029
