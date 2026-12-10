import DkLaw.Basic

namespace DkLaw.D.B20220148905
open DkLaw

def law : Law :=
  ⟨"B20220148905", "/eli/lta/2022/1489", "BEKH",
   "Bekendtgørelse om regulering af erstatningsbeløb i henhold til lov om erstatning fra staten til ofre for forbrydelser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 9", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220148905
