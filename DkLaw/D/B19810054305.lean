import DkLaw.Basic

namespace DkLaw.D.B19810054305
open DkLaw

def law : Law :=
  ⟨"B19810054305", "/eli/lta/1981/543", "BEKH",
   "Bekendtgørelse om opgørelse og fradrag for forskelsbeløb m.v. vedrørende landbrugets husdyrbesætninger", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 1", "1", 3⟩, ⟨"§ 2, stk. 1", "1", 4⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 2", "1", 3⟩, ⟨"§ 2, stk. 2", "1", 4⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 3⟩, ⟨"§ 3, stk. 1", "1", 4⟩, ⟨"§ 3, stk. 2", "1", 3⟩, ⟨"§ 3, stk. 2", "1", 4⟩, ⟨"§ 3, stk. 3", "1", 3⟩, ⟨"§ 3, stk. 3", "1", 4⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 5", "3", 0⟩, ⟨"§ 4, stk. 5", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 3⟩, ⟨"§ 5, stk. 3", "4", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19810054305
