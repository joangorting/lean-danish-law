import DkLaw.Basic

namespace DkLaw.D.A20080008530
open DkLaw

def law : Law :=
  ⟨"A20080008530", "/eli/lta/2008/85", "LOVH",
   "Lov om bemyndigelse til opsigelse af dobbeltbeskatningsoverenskomster mellem Danmark og henholdsvis Frankrig og Spanien", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 2", "1", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "1", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20080008530
