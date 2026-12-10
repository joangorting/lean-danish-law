import DkLaw.Basic

namespace DkLaw.D.B20230146505
open DkLaw

def law : Law :=
  ⟨"B20230146505", "/eli/lta/2023/1465", "BEKH",
   "Bekendtgørelse om forældrebestyrelser i særlige dagtilbud", "",
   (.node (.node .leaf "1" ⟨"active", 9, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 3⟩, ⟨"§ 2, stk. 4", "1", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230146505
