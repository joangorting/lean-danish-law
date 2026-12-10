import DkLaw.Basic

namespace DkLaw.D.A20050052830
open DkLaw

def law : Law :=
  ⟨"A20050052830", "/eli/lta/2005/528", "LOVH",
   "Lov om visse personalemæssige spørgsmål i forbindelse med de færøske myndigheders overtagelse af sager og sagsområder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "2", 3⟩, ⟨"§ 6", "2", 4⟩, ⟨"§ 6", "2", 5⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7", "2", 3⟩, ⟨"§ 8, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20050052830
