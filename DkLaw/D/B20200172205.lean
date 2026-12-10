import DkLaw.Basic

namespace DkLaw.D.B20200172205
open DkLaw

def law : Law :=
  ⟨"B20200172205", "/eli/lta/2020/1722", "BEKH",
   "Bekendtgørelse om kompensationsordning for den folkeoplysende voksenundervisning (aftenskoler), daghøjskoler og Folkeuniversitet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 6, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 3⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 2", "6", 3⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 2", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200172205
