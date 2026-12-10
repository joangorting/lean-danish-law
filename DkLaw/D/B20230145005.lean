import DkLaw.Basic

namespace DkLaw.D.B20230145005
open DkLaw

def law : Law :=
  ⟨"B20230145005", "/eli/lta/2023/1450", "BEKH",
   "Bekendtgørelse om indbetaling af ATP-bidrag for modtagere af fleksløntilskud", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 2⟩, ⟨"§ 1, stk. 2", "3", 3⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 3, stk. 3", "124", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 3", "§ 124", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230145005
