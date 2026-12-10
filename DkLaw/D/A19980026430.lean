import DkLaw.Basic

namespace DkLaw.D.A19980026430
open DkLaw

def law : Law :=
  ⟨"A19980026430", "/eli/lta/1998/264", "LOVH",
   "Lov om fornyelse af visse kollektive overenskomster m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 10", "12", 0⟩, ⟨"§ 10", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19980026430
