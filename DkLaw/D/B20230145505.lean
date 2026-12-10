import DkLaw.Basic

namespace DkLaw.D.B20230145505
open DkLaw

def law : Law :=
  ⟨"B20230145505", "/eli/lta/2023/1455", "BEKH",
   "Bekendtgørelse om indbetaling af bidrag til den obligatoriske pensionsordning for modtagere af dagpenge efter barselsloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "47 a", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 47 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230145505
